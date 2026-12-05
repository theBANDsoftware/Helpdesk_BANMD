# Individuell reflektion

<!--
  INSTRUKTION
  Varje person skriver en egen reflektion. Kopiera den här filen och döp kopian efter dig själv,
  t.ex. "lina-svensson.md". Lämna MALL.md orörd.

  Det som står under "Underlag" är fakta hämtade från Jira, GitHub och dokumentationen.
  Skriv om det med egna ord och lägg till dina egna tankar. Ta bort underlagsrubrikerna när du är klar.

  Reflektionen är en del av examinationen (projektinlämningen) och bedöms individuellt.
  Den ska visa vad DU har gjort och lärt dig, och hur du förstår begreppen i kursen.

  - Skriv i jag-form.
  - Var konkret: ge exempel från projektet och länka till dina pull requests, issues och retron där det passar.
  - Både det som gick bra och det som gick mindre bra är värdefullt. Det viktiga är vad du lärt dig av det.
  - Omfattning: [bestäms av läraren]

  Tips: skriv stödord efter varje retro under kursen. Då har du material när det är dags att skriva.
-->

**Namn:** Adli Anabtawi
**Grupp:** the BANMD
**Projekt:** Helpdesk, ett enkelt ärendesystem för IT-fel

## 1. Mitt bidrag

<!--
  Vad har du byggt, granskat och ansvarat för? Länka till dina viktigaste pull requests och issues.
  Vilka roller har du haft (Product Owner, Scrum Master, Developer) och under vilka sprintar?
-->

**Underlag (fakta från Jira och GitHub, skriv om med egna ord):**

- **Roller:** Product Owner i sprint 4 och Scrum Master i sprint 1.
- **Kort jag ansvarade för:**
  - TB-22 Välja vem man är
  - TB-30 Svara på kommentarer i mitt ärende
  - TB-47 Samma felkod för otillåtna åtgärder
  - TB-52 Se antalet ej tilldelade ärenden
  - TB-80 Skriva en lösning när ett ärende markeras som löst
  - TB-81 Ändra kategori på ett ärende
  - TB-83 Klicka på en anmälare och se alla dennes ärenden
  - TB-63 Tester för behörighetsreglerna i TicketService
  - TB-33 Logga in med lösenord, tillsammans med Noah
  - TB-11 Projektskelett och TB-12 PR-mall och regler för granskning
  - Dokumentation: Definition of Done, user stories, planering av sprint 1 och 4 (TB-37, TB-85), retro för sprint 1 (TB-53) och dokumentation för sprint 3
- **Mina pull requests (urval):** [#1](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/1), [#23](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/23), [#28](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/28), [#30](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/30), [#37](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/37), [#50](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/50), [#64](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/64), [#74](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/74), [#77](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/77), [#83](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/83), [#91](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/91), [#97](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/97)
- **Pull requests jag godkänt:** 12 st, t.ex. [#73](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/73), [#69](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/69), [#63](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/63), [#52](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/52), [#49](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/49), [#48](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/48)



## 2. Att arbeta agilt

<!--
  Lärandemål 1.
  Hur har ni arbetat enligt Scrum i praktiken? Vad fungerade, och vad anpassade ni?
  Jämför med en annan projektmetod, t.ex. vattenfall eller Kanban: hur hade projektet gått med den?
-->

**Underlag (fakta från repot, skriv om med egna ord):**

- Fem sprintar på en vecka var (vecka 3–7). Planning, review och retro på måndagarna, och daily standup kl. 20.00–20.15 som Scrum Master loggade i `standup.md`.
- Product Owner och Scrum Master roterade varje sprint, i en ordning som lottades 2026-10-26 (gruppkontraktet).
- Vi använde en Jira-board i stället för GitHub Issues (beslut 3).
- Exempel på åtgärder från retrorna:
  - Sprint 1: allt som ska visas på reviewn är mergat senast fredag kväll.
  - Sprint 3: retron hålls direkt efter reviewn, och tar någon över ett kort flyttas det i Jira direkt.
  - Sprint 4: styla medan man bygger en komponent, och ta bort onödig kod.



## 3. Planering

<!--
  Lärandemål 2.
  Hur har ni använt MVP, user stories, acceptanskriterier och estimering?
  Ge ett exempel på en story som var bra skriven och en som inte var det. Hur märkte ni skillnaden?
  Hur väl stämde er estimering? Hur ändrades er MVP under projektet, och varför?
-->

**Underlag (fakta från repot, skriv om med egna ord):**

- MVP:n hade först 7 punkter och slutade på 12. Prioritet och skärmdumpar kom till i sprint 2, statistik i sprint 3, vanliga frågor i sprint 4 (beslut 15) och notiser i sprint 5 (TB-84).
- Inloggning med lösenord var planerad till "Senare" men blev klar i sprint 5 (TB-33). 14 av 15 stories blev klara. Kvar är mejl när ett ärende är löst (TB-34).
- Vi estimerade med S, M och L:

  | Sprint | Planerat | Klart |
  |---|---|---|
  | 1 | 2 S, 2 M (och 1 S i reserv) | |
  | 2 | 1 XS, 4 S, 1 M, 1 L | |
  | 3 | | 8 kort |
  | 4 | 9 S, 4 M och 5 kort utan storlek | 18 av 20 kort |
  | 5 | 5 S, 2 M, 2 L | 11 av 11 kort |

- TB-79 och TB-82 blev inte klara i sprint 4 och följde med in i sprint 5.
- TB-33 Inloggning bedömdes som L, med en anteckning om att göra en undersökning först, eftersom ingen hade byggt inloggning med Spring Security förut.



## 4. Kvalitet och samarbete i teamet

<!--
  Lärandemål 3.
  Hur har gruppkontraktet och Definition of Done påverkat ert arbete?
  Ändrades något av dem under kursen? Varför?
  Beskriv en situation där samarbetet inte fungerade och vad ni gjorde åt det.
-->

**Underlag (fakta från repot, skriv om med egna ord):**

- Definition of Done version 1 ([#1](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/1)). Punkt 9 om mobilbredd lades till ([#24](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/24)). Efter retron i sprint 1 flyttades "Inför sprint review" från söndag kväll till fredag kväll.
- Ändringar i gruppkontraktet:
  - 2026-10-21: regler för granskning, PR-storlek och vem som mergar.
  - 2026-10-26: standup kl. 20.00 och rotation av PO och Scrum Master.
  - 2026-11-08: ingen Jira-nyckel i commits (beslut 12).
- Fyra godkännanden räcker för en PR till `main` (beslut 13).



## 5. Git och kodgranskning

<!--
  Lärandemål 4 och 6.
  Hur har ni arbetat med branches, pull requests och kodgranskning?
  Ge exempel på en granskning du gjort eller fått som gjorde koden bättre.
  Har du löst en merge-konflikt? Hur gick det till?
-->

**Underlag (fakta från repot, skriv om med egna ord):**

- Vi arbetade med `develop` och `main`. Varje kort fick en egen branch från `develop`, och `develop` mergades till `main` inför varje review.
- Jira-nyckeln står i branchen och i PR:en men inte i commits (beslut 4 och 12). PR-mallen och reglerna för granskning kom i TB-12.
- 80 pull requests mergades under projektet. Ingen granskning på GitHub var "Request changes". Synpunkter gavs som kommentarer eller muntligt.
- Flera kort rörde samma filer, och vi fick lägga egna kort på mergefixar (TB-43, TB-58, TB-86). Inloggningen (TB-33) ersatte headern `X-User-Id` och krockade med nästan alla kort i sprint 5.



## 6. AI i arbetet

<!--
  Hur har du använt AI-verktyg under projektet: i kod, planering, kodgranskning eller dokumentation?
  Ge minst ett exempel där AI hjälpte och ett där du fick rätta eller välja bort det AI föreslog.
  Vad har du lärt dig om när AI är användbart och när det inte är det?
-->



## 7. Vad jag tar med mig

<!--
  Lärandemål 7.
  Vad skulle du göra likadant i nästa projekt? Vad skulle du göra annorlunda?
  Vad har du lärt dig om dig själv som utvecklare i ett team?
-->


