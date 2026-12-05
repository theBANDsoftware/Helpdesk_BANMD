# Retrospektiv: sprint 5

**Datum:** 2026-11-30
**Deltagare:** Adli Anabtawi, Bleart Rama, David Andersson, Noah Fältman, Mustafa Samir
**Leds av:** Bleart Rama (Scrum Master sprint 5)

## Förra retrons åtgärder

| Åtgärd | Blev den av? | Hjälpte den? |
|---|---|---|
| Styla medan man bygger en komponent | Ja | Ja, nya komponenter fick sin stil direkt och vi slapp en stor stylingrunda i slutet |
| Ta bort onödig kod | Delvis | Delvis. Det finns fortfarande dubbel och oanvänd kod kvar, t.ex. `.pill-info` två gånger i `index.css` och `getMyTickets()` i `ticketsApi.ts` |

## Vad gick bra?

- Alla 11 kort i sprinten blev klara.
- TB-79 och TB-82, som rullade över från sprint 4, blev klara.
- Inloggning med lösenord (TB-33) blev klar, trots att den var planerad till "Senare".
- `develop` mergades till `main` i tid före reviewn.

## Vad gick mindre bra?

- Inloggningen (TB-33) ersatte headern `X-User-Id` och krockade med nästan alla andra kort i sprinten.
- Två personer skrev i samma fil i docs-branchen samtidigt, och branchen hette `Sprint-5-docs` på GitHub men `sprint-5-docs` lokalt. Det gav en merge-konflikt och förvirring.
- Kort som legat länge i backloggen hade acceptanskriterier och anteckningar som inte stämde längre, t.ex. sidan "Mina tilldelade ärenden" som inte fanns och `getMyTickets()` som anropar en endpoint som inte finns.
- Retron fylldes inte i direkt efter mötet utan i efterhand.

## Åtgärder till nästa projekt

Sprint 5 var den sista sprinten, så åtgärderna gäller nästa projekt.

| Åtgärd | Ansvarig |
|---|---|
| Läs igenom acceptanskriterier och anteckningar innan man börjar på ett kort, och uppdatera dem om de inte stämmer längre. | Den som tar kortet |
| Stora ändringar som rör hela appen, som inloggning, görs i början av projektet eller av en sprint, och gruppen får veta det på standupen. | Product Owner |
| Delade dokument skrivs i en gemensam branch med ett bestämt namn, och man kör `git pull` innan man börjar skriva. Retron fylls i under mötet. | Scrum Master |

## Ändringar i Definition of Done eller gruppkontrakt

- Inga ändringar. Det var sista sprinten.