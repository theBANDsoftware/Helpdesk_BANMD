# Databasschema

Utkast, version 1 (2026-10-19). Utgår från Must-storyna i backloggen. Ska bli klart i pass 3.

## Diagram

![Databasschema](bilder/databasschema.png)

Samma schema som Mermaid. GitHub ritar upp det, och det är lätt att ändra:

```mermaid
erDiagram
    USERS ||--o{ TICKETS : "anmäler (created_by)"
    USERS |o--o{ TICKETS : "tilldelas (assigned_to)"
    TICKETS ||--o{ COMMENTS : har
    USERS ||--o{ COMMENTS : skriver
    TICKETS ||--o{ ATTACHMENTS : har
    USERS ||--o{ ATTACHMENTS : "laddar upp"
    USERS ||--o{ NOTIFICATIONS : "får (recipient_id)"
    TICKETS ||--o{ NOTIFICATIONS : gäller

    USERS {
        bigint id PK
        varchar name "NOT NULL"
        enum role "EMPLOYEE | IT_ADMIN"
        varchar email "NULL, unik, för inloggning"
        varchar password_hash "NULL, BCrypt"
    }
    TICKETS {
        bigint id PK
        varchar title "NOT NULL, max 120"
        text description "NOT NULL"
        enum category "COMPUTER | PRINTER | NETWORK | ACCOUNT | OTHER"
        enum status "NEW | IN_PROGRESS | RESOLVED | WITHDRAWN"
        bigint created_by FK "NOT NULL"
        bigint assigned_to FK "NULL = ej tilldelad"
        datetime created_at
        datetime updated_at
    }
    COMMENTS {
        bigint id PK
        bigint ticket_id FK "NOT NULL"
        bigint author_id FK "NOT NULL"
        text body "NOT NULL"
        datetime created_at
    }
    ATTACHMENTS {
        bigint id PK
        bigint ticket_id FK "NOT NULL"
        bigint uploaded_by FK "NOT NULL"
        varchar original_filename "NOT NULL"
        varchar storage_key "NOT NULL, unik, nyckel i B2"
        varchar content_type "image/png | image/jpeg"
        bigint size_bytes "NOT NULL"
        datetime created_at
    }
    NOTIFICATIONS {
        bigint id PK
        bigint recipient_id FK "NOT NULL"
        bigint ticket_id FK "NOT NULL"
        varchar text "NOT NULL, max 255"
        datetime created_at
        datetime read_at "NULL = oläst"
    }
```

## Tabeller

| Tabell | Innehåll |
|---|---|
| `users` | En person som använder appen, med rollen anställd (`EMPLOYEE`) eller IT-ansvarig (`IT_ADMIN`). Fylls med testdata från start. Man loggar in med `email` och lösenord, som sparas som en BCrypt-hash i `password_hash` (TB-33). |
| `tickets` | Ett ärende. Har alltid en anmälare (`created_by`) och kan vara tilldelat en IT-ansvarig (`assigned_to`) eller ingen. |
| `comments` | En kommentar i ett ärende, skriven av en anställd eller en IT-ansvarig. |
| `attachments` | En bifogad bild i ett ärende (TB-35). Själva bilden ligger i Backblaze B2 under `storage_key`, inte i databasen (beslut 11). |
| `notifications` | En notis till den som anmält ett ärende, när någon annan har kommenterat, ändrat status eller tilldelat det (TB-84). `read_at` är tom tills notisen är läst. |

Tabellen heter `users` och inte `user`, eftersom `user` är ett nyckelord i flera databaser.

## Vilka stories behöver vad?

| Story | Tabeller och fält |
|---|---|
| Välja vem man är | `users` (name, role). Att valet finns kvar efter omladdning sparas i webbläsaren, inte i databasen. |
| Anmäla ett fel | `tickets` (title max 120 tecken, description, category, status = `NEW`, created_by, created_at) |
| Se mina ärenden / Se alla ärenden / Filtrera på status | `tickets`, plus `users` för anmälarens och den tilldelades namn |
| Öppna ett ärende | `tickets`, `users` |
| Ändra status | `tickets.status`, `tickets.updated_at` |
| Tilldela ett ärende | `tickets.assigned_to` |
| Kommentera / Svara på kommentarer | `comments` |
| Bifoga skärmdump | `attachments`, plus bildfilen i B2 |
| Notiser i appen | `notifications`, plus `tickets` för vilket ärende notisen gäller |

## Designval

- **Kategori och status är enum och lagras som text** (`@Enumerated(EnumType.STRING)` i JPA). Värdena är få och ändras inte av användarna. Lagras som text så att databasen går att läsa och så att det går att byta till en egen tabell senare. Se beslut 5 i beslutsloggen.
- **`tickets` har två kopplingar till `users`:** anmälare (`created_by`) och tilldelad (`assigned_to`). I JPA blir det två `@ManyToOne` med var sin `@JoinColumn`. Att `assigned_to` är tomt betyder "Ej tilldelad".
- **Bara IT-ansvariga får tilldelas.** Det kan inte databasen kontrollera, så det görs i service-lagret.
- **E-post och lösenord lades till med inloggningen (TB-33).** Båda får vara tomma, och en användare utan dem kan inte logga in. Lösenordet sparas aldrig i klartext, bara som en BCrypt-hash, och inga lösenord ligger i repot. David sätter dem för hand (se `database/README.md`).
- **Förslag:** kommentarer tas bort tillsammans med sitt ärende (cascade). Ingen story tar bort ärenden, men det är bestämt om det behövs.

## Planerade utökningar

Ingen story i backloggen kräver att strukturen ändras. Alla senare stories lägger bara till kolumner eller tabeller.

| Story | Vad den kräver | Typ av ändring |
|---|---|---|
| Ange hur bråttom det är (Should) | Kolumnen `urgency` i `tickets`, standardvärde Normal | Lägger till |
| Logga in med lösenord (Should) | `email` och `password_hash` i `users` (beslut 17) | Lägger till, i sprint 5 (TB-33) |
| Mejl när ärendet är löst (Could) | `email` i `users` (samma som ovan) | Lägger till |
| Bifoga skärmdump (Could) | Ny tabell `attachments` kopplad till `tickets` | Klar i sprint 2 (`V3__skapa_attachments.sql`) |
| Statistik per kategori (Could) | Inget nytt. Räknas fram ur befintlig data. | Ingen |

## Hur tabellerna skapas

Tabellerna skapas med SQL-skripten i [`database/`](../database/README.md), som David kör för hand på VPS:en (beslut 8). Hibernate skapar eller ändrar inga tabeller (`ddl-auto=none`).

| Skript | Innehåll |
|---|---|
| `V1__skapa_tabeller.sql` | `users`, `tickets` och `comments` enligt diagrammet ovan |
| `V2__testdata.sql` | Fyra anställda, två IT-ansvariga, tre ärenden och tre kommentarer |
| `V6__inloggning.sql` | `email` och `password_hash` i `users`, och e-post till testanvändarna (TB-33) |

När schemat ändras läggs ett nytt skript till med nästa nummer. Ett skript som redan har körts ändras aldrig. Den som ändrar schemat säger till på standupen, och bara en i taget ändrar schemat.
