# Sprint review: sprint 5

<!--
  INSTRUKTION
  Del 1 fylls i INNAN reviewn, senast fredag kväll. Det är ert manus.
  Del 2 fylls i UNDER eller DIREKT EFTER reviewn.

  Reviewn med läraren är ungefär 20 minuter:
  - Sprintmål och vad som blev klart (2 min)
  - Demo av fungerande mjukvara (10 min)
  - Feedback och frågor (8 min)

  Visa bara stories som uppfyller Definition of Done. Halvfärdigt redovisas under "Blev inte klart".
  Demot ska köras på riktigt, inte med skärmdumpar. Testa det innan.
-->

**Datum:** 2026-11-30
**Deltagare:** Adli Anabtawi, Bleart Rama, David Andersson, Noah Fältman, Mustafa Samir, läraren

## Del 1: Förberedelse

### Sprintmål

<!-- Kopiera från planning.md. -->

Användare loggar in med lösenord, och appen och dokumentationen är redo för slutredovisningen.

**Uppnåddes sprintmålet?** Ja

Man loggar nu in med e-post och lösenord, och backend släpper inte igenom något anrop utan giltig inloggning. README:n beskriver appen som den är i dag, och demoguiden finns i `docs/demoguide.md`. Alla kort i sprinten blev klara, även de två som följde med från sprint 4.

### Blev klart

> **Exempel:**
>
> | Issue | Story | Visas av |
> |---|---|---|
> | #3 | Skapa ett hushåll | Sara |
> | #4 | Lägga till en syssla | Lina |
> | #7 | Visa lista med sysslor | Jonas |

| Issue | Story | Ansvarig |
|---|---|---|
| TB-33 | Logga in med lösenord | Noah och Adli |
| TB-79 | Se vilka ärenden som har ett nytt svar från anmälaren | Bleart |
| TB-82 | Se mina liknande öppna ärenden när jag skriver en rubrik | Bleart |
| TB-84 | Få notiser i appen när något händer i mina ärenden | David |
| TB-63 | Tester för behörighetsreglerna i TicketService | Adli |
| TB-60 | Tillbaka till användarlistan om den valda användaren inte finns | Mustafa |
| TB-59 | Mina tilldelade ärenden hämtas med en SQL-fråga | Noah |
| TB-89 | Ändra felaktig statistik till FAQ i mobilversion, och "vanliga frågor" till "FAQ" | Mustafa |
| TB-65 | README och demoguide inför slutredovisningen | David |

Utöver dessa blev två buggfixar klara: skalningen av detaljvyn (TB-90) och tillbakaknappen i detaljvyn (TB-91), båda av David. Totalt 11 av 11 kort, mot 18 av 20 i sprint 4.

TB-60 byggdes för listan där man valde vem man var. Efter inloggningen (TB-33) loggas man i stället ut och skickas till inloggningen, med ett meddelande om varför.

### Blev inte klart

<!-- Vad och varför? Det är inget misslyckande, men det ska förklaras. -->

> **Exempel:** #9 Projektskelett blev klart, men databasen körs bara lokalt hos Amir. Vi underskattade hur lång tid Docker-uppsättningen tog.

Alla kort i sprinten blev klara.

### Hela projektet

Det här är sista reviewn, så vi sammanfattar också hela projektet.

| Sprint | Sprintmål |
|---|---|
| 1 | En anställd kan välja vem hen är, anmäla ett fel och se sina egna ärenden i en lista som hämtas från databasen. |
| 2 | Etablera full dialog och prioritering i ärenden med stöd för kommentarer, bilagor och statusfiltrering/sortering. |
| 3 | Varje roll kan bara göra det den får och får tydliga svar när något inte är tillåtet, och IT-ansvariga får bättre överblick över ärendena. |
| 4 | Ett ärende kan följas hela vägen från anmälan till dokumenterad lösning, och öppnas igen om felet kommer tillbaka, i en app som är enhetlig på alla sidor. |
| 5 | Användare loggar in med lösenord, och appen och dokumentationen är redo för slutredovisningen. |

Alla fem sprintmål uppnåddes.

- **MVP:n:** alla 12 punkter i `docs/mvp.md` är klara. Fyra av dem lades till under projektets gång: prioritet och skärmdumpar (sprint 2), statistik (sprint 3), vanliga frågor (sprint 4) och notiser (sprint 5).
- **User stories:** 14 av 15 är klara. Inloggning med lösenord var planerad till "Senare" men blev klar i sprint 5. Kvar är bara mejl när ett ärende är löst (TB-34).
- **Kvar i backloggen:** TB-34 Mejl när mitt ärende är löst, TB-64 Ta bort oanvänd kod i frontend och TB-69 Dela upp TicketDetail.
- **Kända brister:** kommentarer och bilagor kontrolleras inte på samma sätt som själva ärendet. En inloggad användare kan läsa kommentarerna och se bildlistan på andras ärenden genom att byta id i adressen, och bilderna går att hämta utan inloggning eftersom `<img>` inte kan skicka med token. Lösenorden till testanvändarna sätts för hand i databasen.

### Demoplan

<!-- I vilken ordning visar ni? Vem gör vad? Berätta det som en användares väg genom appen, inte story för story. -->

Eftersom det är sista reviewn visar vi hela appen och inte bara sprint 5. Demot följer demoguiden (`docs/demoguide.md`): ett ärende hela vägen från anmälan till lösning, med Anna i ett vanligt fönster och Maria i ett privat, så att notiserna syns när de kommer. Det är mycket på 10 minuter, så öva en gång innan och håll varje steg kort.

1. Anna Lind (anställd) försöker logga in med fel lösenord och får ett felmeddelande. Sedan loggar hon in. (TB-33)
2. Anna läser FAQ och hittar inget svar. (TB-77)
3. Anna börjar skriva en rubrik och ser att hon redan har liknande öppna ärenden. Hon anmäler felet med en skärmdump och skriver en kommentar. (TB-82 och TB-35)
4. Anna slår på notiser i webbläsaren. (TB-84)
5. Maria Nordin (IT-ansvarig) loggar in och ser alla ärenden och hur många som inte är tilldelade. Hon filtrerar på kategori, söker på Anna och ser hur länge ärendena har varit öppna. Annas ärende har märket Nytt svar. (TB-76, TB-75 och TB-79)
6. Maria tar ärendet direkt i listan. (TB-62)
7. Maria öppnar ärendet, ändrar kategori, sätter prioritet Hög och status Pågående och svarar Anna. (TB-81 och TB-32)
8. Maria markerar ärendet som löst och skriver vad som gjordes. Lösningen hamnar bland kommentarerna. (TB-80)
9. Maria visar statistiken per kategori. (TB-36)
10. Anna får en notis i menyn och i webbläsaren, öppnar ärendet från notisen och ser lösningen. Felet kommer tillbaka, och hon öppnar ärendet igen. (TB-84 och TB-73)
11. Anna loggar ut. Hon skickas till inloggningen och kommer inte åt någon sida genom att skriva adressen direkt. (TB-33)
12. Visa appen i mobilbredd. (TB-66, TB-67, TB-70, TB-71 och TB-89)

PO eller Scrum Master kör demot. TB-59 och TB-63 syns inte i appen. De nämns under "Blev klart", och testerna i TB-63 kan visas kort med `./mvnw test` om det finns tid.

### Frågor till läraren

<!-- Något ni vill ha feedback på eller är osäkra på? -->

- Vad behöver vara med i slutinlämningen utöver koden, README:n och de individuella reflektionerna?
- Vi har en känd brist i behörigheten för kommentarer och bilder (se "Kända brister" ovan). Räcker det att redovisa den, eller borde den ha rättats före slutredovisningen?
- Token från inloggningen sparas i localStorage (beslut 19). Räcker det för ett projekt av den här storleken, eller borde vi ha använt en cookie?
- Det finns bara tester i backend. Hur mycket borde vi ha testat i frontend?

## Del 2: Efter reviewn

### Feedback

> **Exempel:** Läraren frågade hur man vet vem som ska göra nästa disk. I deras kollektiv turas man om varje vecka i stället för att tilldela.

-
-

### Ändringar i backloggen

<!-- Nya stories, ändrad prioritet, stories som tagits bort. Länka issues. -->

> **Exempel:** Ny story #15 "Turordning per vecka" som Must. "Tilldela en syssla" (#5) sänks till Should.

-
