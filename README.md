# Record Only

Record Only nahrává hovory na Macu, ať jsou v Meetu, Teams, Zoomu nebo jinde, a přímo v Macu je
přepíše na text. Z přepisu pak napíše zápis s úkoly. Nahrávky i přepisy se ukládají jen v tvém Macu.

[![Stáhnout pro Mac](stahnout-pro-mac.svg)](https://github.com/honzavoz/record-only/releases/latest/download/Record-Only.dmg)

Mac s čipem M1 nebo novějším, macOS 14.2 nebo novější.

## Co potřebuješ

- Mac s čipem M1 nebo novějším (M2, M3, M4…).
- macOS 14.2 nebo novější, kvůli nahrávání zvuku z Macu.

## Instalace

Vyber si jednu ze dvou cest. V Aplikacích se Record Only jmenuje Meetily, v liště nahoře Record Only.

### A. Ze staženého souboru

Klikni na tlačítko Stáhnout pro Mac nahoře. Stáhne se soubor `Record-Only.dmg`, najdeš ho ve
Stažených souborech. Otevři ho dvojklikem, ukáže se okno s Meetily. Dál:

1. Otevři Meetily dvojklikem.
2. Napoprvé ho macOS zastaví. Otevři Nastavení systému › Soukromí a zabezpečení, sjeď dolů a klikni na
   Přesto otevřít. Potvrď to heslem nebo Touch ID, a když se macOS zeptá ještě jednou, klikni znovu na
   Přesto otevřít. Kdyby se Meetily neotevřel, otevři ho znovu dvojklikem.
3. Meetily se sám přesune do Aplikací a provede tě nastavením.

Stačí to udělat jednou.

### B. Jedním příkazem v Terminálu

Otevři Terminál a vlož do něj tenhle řádek:

```
curl -fsSL https://raw.githubusercontent.com/honzavoz/record-only/main/install.sh | bash
```

Příkaz stáhne poslední verzi, zkontroluje její kontrolní součet a podpis a dá ji do Aplikací. Heslo
nepotřebuje. Když už v Aplikacích Meetily je, nejdřív se zeptá, jestli ho nahradit, a starou
aplikaci pak dá do Koše. Takhle nainstalovanou aplikaci macOS neblokuje, takže „Přesto otevřít“
potřeba není.

## První spuštění

Při prvním spuštění tě provede průvodce:

- Stáhne model na přepis a model na zápisy. Stahují se na pozadí a na nic se nečeká.
- Na jedné obrazovce povolíš mikrofon, zvuk z Macu, obrazovku, Připomínky, kalendář a oznámení.
  U obrazovky si macOS řekne o heslo nebo Touch ID a pak chce aplikaci restartovat. Průvodce ji
  restartuje a pokračuje, kde skončil. Bez mikrofonu a zvuku z Macu se hovor nenahraje, ostatní je
  nepovinné.
- Když je povolení v Nastavení systému zapnuté a přesto nefunguje, klikni u něj na
  „Nejde to, i když je to zapnuté?“. Record Only smaže svůj záznam a macOS se zeptá znovu.
- Krátký test ověří, že Record Only slyší tebe i zvuk z Macu.
- Jestli používáš Codex nebo Claude Code, každý propojíš jedním kliknutím. Record Only dá příkaz
  `recordonly` do `~/.local/bin`, přidá tu složku do PATH, když tam chybí, a zaregistruje se přes jejich
  vlastní příkaz `mcp add`. Odpojit jde příkazem `codex mcp remove meetily` nebo
  `claude mcp remove -s user meetily`.
- Jestli máš Codex Computer History, průvodce požádá o plný přístup k disku. Record Only z něj pak k
  hovorům se záznamem obrazovky doplní, co bylo během hovoru otevřené.
- Nakonec zapne spouštění po přihlášení, aby Record Only poznal každý hovor. Vypnout to jde v Nastavení
  systému › Obecné › Aktivace položek a rozšíření při přihlášení, v seznamu Otevřít při přihlášení.

Průvodce jde kdykoli spustit znovu v Nastavení › Průvodce nastavením. Když macOS některé povolení
později zruší, Record Only ti to při spuštění oznámí a jedním kliknutím otevřeš průvodce, kde ho
povolíš znovu.

Zápisy píše model přímo v Macu. V Nastavení si místo něj můžeš nastavit vlastní AI (OpenAI, Claude,
Groq nebo OpenRouter).

## Aktualizace

- Record Only se po spuštění a pak jednou denně podívá, jestli je nová verze. Dá ti vědět, ale
  nainstaluje ji, až když na to klikneš. Během nahrávání, přepisu nebo psaní zápisu nic
  neinstaluje.
- Než novou verzi nainstaluje, zálohuje se do Filmy › meetily-recording-backups: aplikaci i svoje
  data, bez stažených modelů. Nechává si poslední tři zálohy, starší dává do Koše. Nahrávky
  zůstávají, kde jsou.
- Když se macOS zeptá, jestli Record Only smí měnit aplikace, povol mu to. Najdeš to v Nastavení
  systému › Soukromí a zabezpečení › Správa aplikací.

## Pozor na původní Meetily

Record Only vychází z aplikace Meetily a v Aplikacích se jmenuje stejně. Jestli tam máš
původní Meetily, Record Only ho nahradí. Příkaz v Terminálu se na to předem zeptá. Při instalaci ze
staženého souboru ti okno řekne, co dělat: přetáhni původní Meetily do Koše a klikni na Pokračovat.

## Soukromí

Nahrávky, přepisy i zápisy se ukládají jen v tvém Macu. Co a kdy aplikace posílá ven, třeba tvé
vlastní AI na zápisy, popisují [Zásady ochrany soukromí](PRIVACY_POLICY.md).

## Licence

Record Only vychází z Meetily Community Edition, jejíž licenci MIT najdeš v [LICENSE.md](LICENSE.md).
Součásti od jiných autorů a jejich licence, včetně FFmpeg a modelů na rozlišení hlasů, jsou v
[THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Zdrojové kódy FFmpeg jsou přiložené ke každé
verzi.

## Otázky

Zeptej se toho, kdo ti poslal odkaz.
