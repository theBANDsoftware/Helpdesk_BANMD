# Sprint planning: sprint 5

<!--
  INSTRUKTION
  Fylls i på måndagen, efter retron. Ungefär 30 minuter.
  1. Titta på retrons åtgärder: påverkar de planeringen?
  2. Bestäm sprintmålet: en mening om vad sprinten ska ge, inte en lista med stories.
  3. Se över kapaciteten: är någon borta?
  4. Välj stories uppifrån i backloggen tills ni tror att ni har tillräckligt. Bara stories med acceptanskriterier.
  5. Sätt en ansvarig per story, och flytta dem till "Att göra" på boarden.
  Det är bättre att ta in för lite och plocka in mer än att ta in för mycket.
-->

**Datum:** 2026-11-23
**Deltagare:** Adli Anabtawi, Bleart Rama, David Andersson, Noah Fältman, Mustafa Samir
**Product Owner denna sprint:** David Andersson
**Scrum Master denna sprint:** Bleart Rama

## Sprintmål

<!-- En mening. Vad ska vara möjligt efter sprinten som inte var det innan? -->

Användare loggar in med lösenord, och appen och dokumentationen är redo för slutredovisningen.

## Kapacitet

<!-- Är någon borta eller har mindre tid den här veckan? -->

Alla är med hela veckan.

## Från förra retron

<!-- Vilka åtgärder från förra retron tar vi med oss in i sprinten? -->

- Styla medan man gör en komponent. Ansvarig: alla.
- Se till att man har tagit bort onödig kod. Ansvarig: alla.

## Valda stories

<!-- Länka issues med #nummer. Storlek: S, M eller L. -->

| Issue | Story | Storlek | Ansvarig |
|---|---|---|---|
| TB-82 | Se mina liknande öppna ärenden när jag skriver en rubrik | S | Bleart |
| TB-79 | Se vilka ärenden som har ett nytt svar från anmälaren | M | Bleart |
| TB-33 | Logga in med lösenord | L | Noah och Adli |
| TB-65 | README och demoguide inför slutredovisningen | S | David |
| TB-89 | Ändra felaktig statistik till FAQ i mobilversion, och "vanliga frågor" till "FAQ" | S | Mustafa |
| TB-84 | Få notiser i appen när något händer i mina ärenden | L | David |
| TB-63 | Tester för behörighetsreglerna i TicketService | M | Adli |
| TB-60 | Tillbaka till användarlistan om den valda användaren inte finns | S | Mustafa |
| TB-59 | Mina tilldelade ärenden hämtas med en SQL-fråga | S | Noah |

**Totalt:** 5 S, 2 M, 2 L
<!-- Jämför med förra sprinten: hur mycket blev klart då? -->

I sprint 4 blev 18 av 20 kort klara.

## Risker och osäkerheter

<!-- Något ni inte vet hur man gör? Beroenden mellan stories? -->

- **TB-79 och TB-82** blev inte klara i sprint 4 och följer med in i sprint 5.
- **TB-33 Inloggning** görs av två personer, Noah och Adli. I Jira går det bara att ha en ansvarig, så där står Noah.
- **TB-33 Inloggning** ersätter headern X-User-Id (beslut 10) och rör därför alla controllers och anropet till backend i frontend. Den krockar med nästan alla andra kort, så den bör mergas tidigt och de andra mergar in develop efter den.
- **TB-65 README och demoguide** kan bara skrivas klart när inga fler funktioner tillkommer, alltså sist i sprinten.
