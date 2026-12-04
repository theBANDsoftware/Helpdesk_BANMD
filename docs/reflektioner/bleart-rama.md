# Individuell reflektion

**Namn:** Bleart Rama
**Grupp:** the BANMD
**Projekt:** Helpdesk, ett enkelt ärendesystem för IT-fel

## 1. Mitt bidrag

Jag har varit utvecklare under hela projektet, Product Owner i sprint 3 och Scrum Master i sprint 5.

Som utvecklare har jag arbetat i hela stacken, både i Spring Boot och i React. Mina kort handlade mest om hur ärenden visas och vem som får se vad:

- **Listor och filter:** TB-24 Se mina ärenden, TB-25 Se alla ärenden och TB-31 Filtrera ärenden på status.
- **Behörighet:** TB-46 Anställd ser bara sina egna ärenden och TB-57 Dölj formulär för anställd som inte är anmälare.
- **Funktioner för IT-ansvariga:** TB-62 Ta ett ärende direkt från Alla ärenden och TB-79 Se vilka ärenden som har ett nytt svar från anmälaren.
- **Funktioner för anställda:** TB-82 Se mina liknande öppna ärenden när jag skriver en rubrik.
- **Städning:** TB-45 Städa kod.

Tre kort lärde jag mig extra mycket av.

I **TB-46** lade jag behörighetskontrollen i `TicketService`: bara IT-ansvariga och den som skapat ärendet får se det, och alla andra får 403 med ett begripligt meddelande i stället för ett serverfel. När jag testade upptäckte jag att kommentarerna fortfarande visades för en anställd som öppnade någon annans ärende, så jag fick dölja dem i frontend. Jag såg också att endpointsen för kommentarer och bilagor inte kontrollerade behörighet, och föreslog ett eget kort för det.

I **TB-79** skrev jag projektets första egna `@Query`. Den hämtar id på alla ärenden där den senaste kommentaren är skriven av anmälaren. Jag valde att göra det i en enda fråga i stället för att hämta kommentarer för varje ärende, så att listan alltid laddas med två SQL-frågor oavsett hur många ärenden det finns (inget N+1-problem).

I **TB-82** upptäckte jag att funktionen `getMyTickets()` som kortet hänvisade till anropade en endpoint som inte fanns. Jag använde i stället samma anrop som ärendelistan och filtrerade på anmälare i frontend.

Mina pull requests (urval): [#41](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/41), [#44](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/44), [#53](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/53), [#56](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/56), [#66](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/66), [#82](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/82), [#93](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/93), [#96](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/96).

Som **Product Owner i sprint 3** formulerade jag sprintmålet, skrev `planning.md` och förberedde `review.md` och det jag skulle säga på sprint review. Jag hanterade också att TB-47 och TB-48 delvis var samma sak, skapade nya kort i backloggen och avgjorde en krock mellan TB-46 och TB-57, där korten hade acceptanskriterier som gick emot varandra. Jag bestämde att TB-46 gällde, och TB-57 kunde stängas som löst av TB-46 utan någon ny kod.

Som **Scrum Master i sprint 5** ledde jag den dagliga standupen, loggade den i `standup.md` och mergade `develop` till `main` inför sprint review.

Jag har godkänt fem pull requests, till exempel [#98](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/98), [#92](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/92), [#89](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/89), [#65](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/65) och [#60](https://github.com/theBANDsoftware/Helpdesk_BANMD/pull/60).

## 2. Att arbeta agilt

Vi körde fem sprintar på en vecka var, vecka 3 till 7. Varje måndag hade vi sprint planning, sprint review och retro, och varje vardag hade vi en kort standup klockan 20.00 som Scrum Master loggade i `standup.md`. Product Owner och Scrum Master roterade varje sprint i en ordning som vi lottade fram, och vi använde en Jira-board i stället för GitHub Issues (beslut 3).

Det som fungerade bäst var rytmen. Eftersom vi visade appen för läraren varje måndag behövde allt vara klart och mergat i tid, och det märktes direkt om något inte fungerade. Retron gjorde att vi faktiskt ändrade arbetssättet under kursen. Efter sprint 1 bestämde vi att allt som ska visas ska vara mergat senast fredag kväll. Efter sprint 3 bestämde vi att retron hålls direkt efter reviewn och att ett kort flyttas i Jira direkt om någon tar över det. Efter sprint 4 bestämde vi att styla medan man bygger en komponent och ta bort onödig kod.

Det vi anpassade från Scrum var framför allt längden på sprintarna och standupen. En vecka är kort för en sprint, men det passade kursen. Standupen hölls på kvällen och på distans eftersom vi inte ses varje dag.

Att rotera rollerna gav mig en bild av båda sidorna. Som Product Owner fick jag tänka på hela backloggen och vad som var viktigast för användaren, inte bara på mina egna kort. Som Scrum Master märkte jag hur mycket små rutiner betyder, som att logga standupen samma kväll och att se till att develop mergas till main i tid. Nackdelen med rotation är att man precis hinner lära sig rollen innan nästa person tar över.

Om vi hade jobbat med vattenfall hade vi bestämt alla krav i början. Vår MVP växte från 7 till 12 punkter, och inloggning med lösenord blev klar trots att den var planerad till "Senare". Mycket av det kom från reviews och retros under kursen, och det hade varit svårt att få in i en plan som låstes från början. Kanban hade kunnat passa eftersom några kort rullade över mellan sprintar, men jag tror att sprintarna och måndagarnas review gav oss en deadline som höll tempot uppe.

## 3. Planering

Vi skrev user stories i formen "Som … vill jag … så att …", med acceptanskriterier som checkboxar och en storlek (S, M eller L). MVP:n bestämde vad som måste finnas, och allt annat hamnade i backloggen.

En story som var **bra skriven** var TB-79. Acceptanskriterierna var konkreta: märket "Nytt svar" ska visas när anmälaren skrev den senaste kommentaren, bara för status Ny och Pågående, försvinna när IT svarar och inte synas för anställda. Anteckningarna sa också att det inte behövdes någon ny tabell och att man skulle undvika en fråga per ärende. Därför visste jag exakt vad jag skulle bygga och vad jag skulle testa.

Ett exempel på när det **inte fungerade** var TB-46 och TB-57. De handlade om samma sak, vad en anställd ska se, men acceptanskriterierna sa emot varandra. Det märkte jag först när jag skulle bygga dem. Ett annat exempel var kort som legat länge i backloggen. I TB-62 och TB-79 stod det "Mina tilldelade ärenden", en sida som inte fanns längre, och i TB-82 hänvisade anteckningen till en funktion som inte fungerade. Jag fick uppdatera acceptanskriterierna innan jag började. Lärdomen är att ett kort ska ses över när man plockar upp det, inte bara när det skrivs.

Estimeringen stämde ganska bra mot slutet. I sprint 4 blev 18 av 20 kort klara och i sprint 5 alla 11. Två av korten som inte blev klara i sprint 4 var mina, TB-79 och TB-82. Ärligt talat hann jag inte börja på dem den sprinten, så de följde med till sprint 5. Ett bra exempel på estimering var TB-33 Inloggning, som fick storlek L och en anteckning om att göra en undersökning först, eftersom ingen i gruppen hade byggt inloggning med Spring Security förut.

MVP:n ändrades under projektet. Prioritet och skärmdumpar kom till i sprint 2, statistik i sprint 3, vanliga frågor i sprint 4 och notiser och inloggning i sprint 5. 14 av 15 stories blev klara. Kvar är mejl när ett ärende är löst (TB-34).

## 4. Kvalitet och samarbete i teamet

Definition of Done gjorde att alla visste när ett kort var klart på riktigt: acceptanskriterierna testade av både den som byggt och granskaren, koden granskad och mergad, ingen kvarglömd felsökningskod och fungerande vyer i mobilbredd. Punkten om mobilbredd (360 px) lades till tidigt, och den var något jag faktiskt kollade när jag granskade.

Både DoD och gruppkontraktet ändrades under kursen när något inte fungerade. Efter retron i sprint 1 flyttades "Inför sprint review" från söndag kväll till fredag kväll, eftersom inte alla hade tid på söndagar. I gruppkontraktet lade vi till regler för granskning och vem som mergar, standup klockan 20.00 och rotation av rollerna. Vi bestämde också att Jira-nyckeln inte ska stå i commits (beslut 12) och att fyra godkännanden räcker för en pull request till `main` (beslut 13), eftersom det inte gick att få fem när ingen får godkänna sin egen.

En situation där samarbetet inte fungerade var när jag granskade TB-51. SQL-skriptet för den nya statusen hade körts på databasen innan koden var mergad, trots att vi hade bestämt att David kör skripten efter merge (beslut 8). Eftersom alla delar samma databas kunde det ha gett serverfel för de andra. Jag tog upp det i granskningen och vi stämde av med David. TB-51 ändrade dessutom samma filer som mitt TB-46, så vi fick prata ihop oss om i vilken ordning de skulle mergas.

## 5. Git och kodgranskning

Vi hade två huvudbrancher, `develop` och `main`. Varje kort fick en egen branch från `develop` med Jira-nyckeln i namnet, och gick in via en pull request med vår PR-mall. Inför varje review mergades `develop` till `main`. Under projektet mergades 80 pull requests.

En granskning som gjorde koden bättre var när jag granskade TB-51. Jag hämtade branchen, slog ihop den lokalt med `develop` utan att committa och testade både det nya kortet och att mina behörighetsregler från TB-46 fortfarande fungerade. Utöver det påpekade jag att 360 px-rutan inte var ikryssad och att SQL-skriptet hade körts för tidigt.

Ingen granskning på GitHub var "Request changes". Synpunkter gav vi som kommentarer eller muntligt. Det fungerade, men i efterhand tycker jag att vi borde ha använt "Request changes" när något faktiskt behövde rättas, så att det syns tydligt i pull requesten.

Jag har löst merge-konflikter flera gånger. Ett exempel var i sprint 5, när jag och David hade ändrat samma rader i `standup.md` i docs-branchen. Jag läste konfliktmarkeringarna, valde den version som hade mest information och slutförde mergen. Det visade sig också att branchen hette `Sprint-5-docs` på GitHub men `sprint-5-docs` hos mig, så `git pull` hittade den inte. Jag lärde mig att Git skiljer på stora och små bokstäver, och att man ska köra `git pull` innan man börjar skriva i en fil som flera delar.

Flera kort rörde samma filer. TB-62 och TB-79 ändrade båda `TicketListItem.tsx`, och vi fick till och med lägga egna kort på mergefixar (TB-43, TB-58 och TB-86). Inloggningen i TB-33 ersatte headern `X-User-Id` och krockade med nästan alla kort i sprint 5. Tidigt i projektet råkade jag också köra formateringen på hela frontend, så att filer som andra skrivit ändrades. Jag ångrade det med `git restore` och formaterar sedan dess bara filer som jag själv har skapat.

## 6. AI i arbetet

Jag har använt AI (Claude) mycket under projektet. Jag använde det som en mer erfaren kollega som tog mig igenom korten steg för steg: vilka filer jag skulle ändra, varför, och hur jag skulle testa. Ibland bad jag om pseudo kod. Jag använde det också för PR-beskrivningar, texter till Jira-kort och dokumenten jag hade ansvar för som Product Owner och Scrum Master.

Ett exempel där AI hjälpte var TB-79. AI föreslog att räkna ut "senaste kommentaren per ärende" i en enda fråga i stället för en fråga per ärende, och förklarade varför det är bättre för prestandan. När jag frågade om det verkligen stämde för just vårt projekt kontrollerades fältnamnen mot våra entiteter och logiken testades med testdata. Sedan startade jag backend för att se att frågan fungerade.

Det fanns också flera tillfällen där AI hade fel och jag fick rätta det:

- I TB-79 föreslog AI en metod i vår DTO som gjorde att MapStruct inte kunde kompilera, eftersom MapStruct tolkade metoden som en setter. Felet syntes när jag byggde, och vi fick ändra metoden.
- AI sa att sprint review var på fredag, men enligt vårt gruppkontrakt var den på måndag.
- När `git pull` misslyckades trodde AI att docs branchen var borttagen. Det var jag som såg på GitHub att den fanns kvar och bara hette något annat.

Det jag har lärt mig är att AI är snabbt och bra på allmänna saker, som hur Spring Data, React Query och Git fungerar, men att det ofta har fel om sådant som är specifikt för vårt projekt, som våra regler, våra beslut och hur koden faktiskt ser ut just nu. Därför måste jag alltid bygga, testa och jämföra med repot själv. Jag har också märkt en risk: när jag får färdig kod går det fortare, men jag förstår den inte lika bra som när jag skriver den själv. Det vill jag vara mer medveten om framöver.

## 7. Vad jag tar med mig

Det jag skulle göra likadant i nästa projekt är att testa andras pull requests lokalt tillsammans med `develop` innan jag godkänner, och att läsa acceptanskriterierna noga innan jag börjar på ett kort. Jag skulle också fortsätta skriva tydliga PR-beskrivningar med teststeg, eftersom det gör granskningen mycket enklare för den andra.

Det jag skulle göra annorlunda är att börja på mina kort tidigare i sprinten, så att de inte rullar över till nästa sprint som TB-79 och TB-82 gjorde. Jag skulle köra `git pull` innan jag skriver i filer som flera delar, och se över gamla kort innan jag plockar upp dem. Jag vill också skriva mer av koden själv innan jag ber AI om en färdig lösning.

Om mig själv som utvecklare i ett team har jag lärt mig att det inte räcker att min egen kod fungerar. Den måste fungera ihop med alla andras, och det kräver kommunikation om vem som ändrar vad och när. Att vara Product Owner och Scrum Master har gjort mig mer intresserad av hela processen och inte bara av koden. Jag har också märkt att jag trivs bäst i backend, med logik, behörighet och databasfrågor, även om jag har arbetat i hela stacken.