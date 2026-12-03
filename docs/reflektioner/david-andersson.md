# Individuell reflektion

<!--
  INSTRUKTION
  Varje person skriver en egen reflektion. Kopiera den här filen och döp kopian efter dig själv,
  t.ex. "lina-svensson.md". Lämna MALL.md orörd.

  Det som står i _[Din tanke: ...]_ är frågor som bara du kan svara på.
  Skriv svaret med egna ord på samma ställe och ta bort hakparentesen.

  Reflektionen är en del av examinationen (projektinlämningen) och bedöms individuellt.
  Den ska visa vad DU har gjort och lärt dig, och hur du förstår begreppen i kursen.

  - Skriv i jag-form.
  - Var konkret: ge exempel från projektet och länka till dina pull requests, issues och retron där det passar.
  - Både det som gick bra och det som gick mindre bra är värdefullt. Det viktiga är vad du lärt dig av det.
  - Omfattning: [bestäms av läraren]

  Tips: skriv stödord efter varje retro under kursen. Då har du material när det är dags att skriva.
-->

**Namn:** David Andersson
**Grupp:** the BANMD
**Projekt:** Helpdesk, ett enkelt ärendesystem för IT-fel

## 1. Mitt bidrag

<!--
  Vad har du byggt, granskat och ansvarat för? Länka till dina viktigaste pull requests och issues.
  Vilka roller har du haft (Product Owner, Scrum Master, Developer) och under vilka sprintar?
-->

Jag var Scrum Master i sprint 2 och Product Owner i sprint 5. Resten av tiden arbetade jag som utvecklare i både frontend och backend.

Tidigt i projektet satte jag upp databasen på min VPS (beslut 6) och skrev SQL-skripten som körs för hand (beslut 8). Jag skrev också MVP-beskrivningen och gruppkontraktet ([#2](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/2)) och började föra beslutsloggen ([#21](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/21)).

Mina största funktioner var:

- **Anmäla och öppna ett ärende** (TB-23, TB-26, [#36](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/36), [#38](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/38)), som blev grunden som många andra kort byggde vidare på.
- **Prioritet** (TB-32, [#55](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/55)) och **statistik per kategori** (TB-36, [#62](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/62)).
- **Filtrering och tid sedan ett ärende öppnades** (TB-61, TB-74, TB-75, TB-76, [#85](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/85), [#86](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/86)).
- **En gemensam komponent för ärendelistorna** och städade listmetoder i backend (TB-68, TB-78, [#78](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/78)).
- **Notiser i appen och i webbläsaren** (TB-84, [#90](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/90)), som var den största storyn jag byggde själv, med ny tabell, backend och frontend.
- **README och demoguide** inför slutredovisningen (TB-65, [#100](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/100)).

Jag gjorde också tre mergefixar (TB-43, TB-58, TB-86) när kort som rörde samma filer krockade, och godkände 20 pull requests från de andra, bland annat inloggningen ([#97](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/97)) och testerna för behörighetsreglerna ([#91](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/91)).

Jag är mest nöjd med den gemensamma komponenten för ärendelistorna (TB-68, TB-78). Den är inte den största funktionen, men den gjorde att alla listor ser ut och fungerar likadant, och att nya listor blev enklare att bygga. Jag gillar att förstå hela kedjan, och här städade jag både frontend och listmetoderna i backend.


## 2. Att arbeta agilt

<!--
  Lärandemål 1.
  Hur har ni arbetat enligt Scrum i praktiken? Vad fungerade, och vad anpassade ni?
  Jämför med en annan projektmetod, t.ex. vattenfall eller Kanban: hur hade projektet gått med den?
-->

Vi körde fem sprintar på en vecka var, med planning, review och retro på måndagarna och en kort standup varje kväll kl. 20. Rollerna Product Owner och Scrum Master roterade varje sprint, så alla fick prova båda. Vi använde Jira i stället för GitHub Issues (beslut 3).

Retrorna ledde till konkreta ändringar. Efter sprint 1 bestämde vi att allt som skulle visas på reviewn skulle vara mergat senast fredag kväll, och efter sprint 3 att retron skulle hållas direkt efter reviewn.

Som Scrum Master i sprint 2 loggade jag standuperna. Som Product Owner i sprint 5 skrev jag sprintmålet, förberedde reviewn och fick ta ställning till fyra beslut om inloggningen tillsammans med gruppen (beslut 16–19).

Det som fungerade bäst var kvällsstandupen. Den var kort, och alla visste vad de andra höll på med, även om vi inte arbetade samtidigt. Det som passade sämst var att vi alla arbetade på olika tider. Scrum utgår från ett team som jobbar tillsammans varje dag, och därför fick vi lägga standupen på kvällen och flytta gränsen för review till fredag kväll.

Med vattenfall hade projektet troligen gått sämre. MVP:n växte från 7 till 12 punkter, och inloggningen som var planerad till "Senare" blev klar i sista sprinten. I vattenfall hade kraven låsts tidigt, och de ändringarna hade blivit svåra att få in.


## 3. Planering

<!--
  Lärandemål 2.
  Hur har ni använt MVP, user stories, acceptanskriterier och estimering?
  Ge ett exempel på en story som var bra skriven och en som inte var det. Hur märkte ni skillnaden?
  Hur väl stämde er estimering? Hur ändrades er MVP under projektet, och varför?
-->

MVP:n började med 7 punkter och slutade med 12. Prioritet, skärmdumpar, statistik, vanliga frågor och notiser lades till under projektet. Inloggning med lösenord var planerad till "Senare" men blev klar i sista sprinten. 14 av 15 stories blev klara.

Vi estimerade korten med S, M och L. I sprint 4 blev 18 av 20 kort klara, och i sprint 5 blev alla 11 klara. Två kort från sprint 4 (TB-79 och TB-82) följde med in i sprint 5.

När jag skrev TB-84, notiserna, började jag med många acceptanskriterier och fick förenkla dem till fem, eftersom det var en MVP och notiserna bara skulle gälla uppdateringar av ärenden.

En story som var bra skriven var TB-23, att anmäla ett ärende. Det var tydligt vad som skulle fyllas i och vad som skulle hända efteråt, så den var lätt att bygga och testa. Sämre var flera kort som vi skrev med hjälp av AI. AI:n fyllde själv i detaljer som vi egentligen inte ville ha, och det märkte vi först när vi skulle bygga korten.

Estimeringen stämde ganska bra. De flesta kort blev klara inom sprinten, och L var rätt för notiserna, eftersom de krävde en ny tabell och både backend och frontend.


## 4. Kvalitet och samarbete i teamet

<!--
  Lärandemål 3.
  Hur har gruppkontraktet och Definition of Done påverkat ert arbete?
  Ändrades något av dem under kursen? Varför?
  Beskriv en situation där samarbetet inte fungerade och vad ni gjorde åt det.
-->

Definition of Done och gruppkontraktet ändrades flera gånger. Efter retron i sprint 1 flyttade vi "Inför sprint review" från söndag kväll till fredag kväll, eftersom alla inte hade tid på söndagen. Vi lade till en punkt om att allt ska fungera i mobilbredd, och att commits inte ska innehålla Jira-nyckeln (beslut 12).

DoD påverkade mitt eget arbete konkret. Innan TB-84 räknades som klar tog jag bort TODO-kommentarer, uppdaterade `mvp.md`, `database/README.md` och `databasschema.md`, och testade i mobilbredd.

Det som fungerade sämst var när flera kort rörde samma filer samtidigt. Då uppstod mergekonflikter, och jag fick göra tre separata mergefixar (TB-43, TB-58, TB-86). Vi löste det genom att prata ihop oss om vem som rörde vilka filer och genom att den som löste konflikten testade att allt fortfarande byggde.


## 5. Git och kodgranskning

<!--
  Lärandemål 4 och 6.
  Hur har ni arbetat med branches, pull requests och kodgranskning?
  Ge exempel på en granskning du gjort eller fått som gjorde koden bättre.
  Har du löst en merge-konflikt? Hur gick det till?
-->

Varje kort fick en egen branch från `develop`, och `develop` mergades till `main` inför varje review med fyra godkännanden (beslut 13). 80 pull requests mergades under projektet.

Jag löste flera mergekonflikter. Den svåraste var i sprint 5. Mustafas TB-60 skickade användaren tillbaka till listan "Vem är du?", men samtidigt hade inloggningen (TB-33) tagit bort den listan och bytt headern `X-User-Id` mot en token. Jag behöll inloggningen från `develop` och flyttade in logiken från TB-60, så att man i stället loggas ut och får ett meddelande på inloggningssidan. Efteråt kontrollerade jag att frontend byggde och att alla tester i backend gick igenom.

Jag gjorde också misstaget att skapa en branch direkt från `origin/develop`, så att den spårade `develop`. När jag skulle pusha nekades jag, eftersom `develop` är skyddad. Då lärde jag mig vad upstream är och hur man tar bort den.

Ingen granskning på GitHub var "Request changes" under hela projektet. Synpunkter gavs som kommentarer eller muntligt.

Jag kan inte peka på någon enskild granskning som tydligt gjorde koden bättre. Våra granskningar blev mest godkännanden, och det mesta löstes i stället muntligt på standupen. I efterhand tror jag att vi hade fått ut mer av granskningarna om vi hade skrivit kommentarerna direkt i pull requesten.


## 6. AI i arbetet

<!--
  Hur har du använt AI-verktyg under projektet: i kod, planering, kodgranskning eller dokumentation?
  Ge minst ett exempel där AI hjälpte och ett där du fick rätta eller välja bort det AI föreslog.
  Vad har du lärt dig om när AI är användbart och när det inte är det?
-->

Jag har använt Claude Code för kod, dokumentation och planering.

Exempel där AI hjälpte:

- Backend för notiserna (TB-84): entitet, repository, service, controller och tester, som jag sedan körde och testade själv.
- Att lösa mergekonflikten mellan TB-60 och inloggningen.
- Att skriva PR-texter, README:n, demoguiden och underlaget till sprintreviewn.

Exempel där jag fick rätta AI:

- Den första versionen av "Notiser" i menyn gick inte att klicka på, och listan såg ut som knappar och passade inte resten av appen. Jag bad om att den skulle se ut som ärendelistan.
- Antalet olästa notiser delades mellan användare när man bytte användare, eftersom användaren saknades i cachenyckeln. Det upptäckte jag när jag testade.
- Jag sade nej till att AI:n skulle testa API:t mot alla användare på egen hand, och kontrollerade det själv i stället.

AI är bra på standardkod och text, som en ny entitet med controller och tester, eller en README. Men jag måste testa resultatet själv, eftersom felen ofta syns först när man använder appen. AI tar också gärna egna beslut om detaljer som man inte bett om, både i kod och i storys. Därför måste jag vara tydlig med vad jag vill ha och läsa igenom det innan det godkänns.


## 7. Vad jag tar med mig

<!--
  Lärandemål 7.
  Vad skulle du göra likadant i nästa projekt? Vad skulle du göra annorlunda?
  Vad har du lärt dig om dig själv som utvecklare i ett team?
-->

Jag skulle fortsätta med en branch per kort och pull requests mot en skyddad `develop`. Det gjorde att ingen kunde förstöra `develop` av misstag, och att det alltid gick att se vad som hörde till vilket kort.

Annorlunda skulle jag ha standups dagtid och mer gemensam arbetstid, så att vi kunde lösa problem tillsammans direkt. Jag skulle också planera kort som rör samma filer så att de görs i ordning i stället för samtidigt, och läsa igenom AI-skrivna storys noggrannare innan de godkänns.

Om mig själv har jag lärt mig att jag gärna tar helhetsansvar, som mergefixar, beslutslogg och README. Jag vill förstå hela kedjan från databas till frontend, och jag är noggrann med detaljer och testar själv innan något räknas som klart.

