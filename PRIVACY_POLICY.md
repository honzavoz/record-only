# Zásady ochrany soukromí Record Only

Platí od 14. 12. 2026.

Record Only je aplikace pro Mac, která nahrává hovory, přepisuje je a píše z nich zápisy. Vychází
z Meetily Community Edition, ale je to nezávislá verze, kterou autoři Meetily neschvalují. Tyhle
zásady platí pro verze ke stažení na https://github.com/honzavoz/record-only.

## Data se ukládají v Macu

Nahrávky, přepisy, zápisy, úkoly, lidé, projekty, nastavení i stažené modely jsou uložené v tvém
Macu. Record Only nemá žádný vlastní server, kam by je posílal. Přepis i rozlišení hlasů běží přímo
v Macu. Na data se vztahují oprávnění tvého účtu v macOS a tvoje zálohy, synchronizace a šifrování
disku.

## Analytika

Aplikace neposílá žádnou analytiku ani telemetrii.

## Co aplikace posílá ven

- **Aktualizace.** Po spuštění a pak jednou denně se Record Only podívá na
  https://github.com/honzavoz/record-only, jestli je nová verze. Stáhne ji, až když na to klikneš.
  GitHub přitom vidí tvoji IP adresu, stejně jako když aplikaci instaluješ z DMG nebo příkazem v
  Terminálu.
- **Modely.** Modely na přepis a na zápisy se stahují z Hugging Face, až když o to požádáš; při
  prvním spuštění tě tím aplikace provede. Před stažením ukáže, odkud model je a pod jakou
  licencí. Hugging Face přitom vidí tvoji IP adresu.
- **Tvoje vlastní AI.** Zápisy může psát model přímo v Macu, nebo poskytovatel AI, kterého si
  nastavíš vlastním klíčem: OpenAI, Anthropic (Claude), Groq, OpenRouter nebo jiná adresa, kterou
  zadáš. Když si ho nastavíš, posílá mu aplikace text, který k práci potřebuje: přepis hovoru a k
  němu jména lidí, projekty a úkoly, které zná, a s GitLabem i názvy a popisy issues. Děje se to po
  přepsání hovoru, dokud zápis a návrhy po hovoru v Nastavení nevypneš, a když o zápis požádáš.
  Pak platí pravidla toho poskytovatele. Co k němu jednou odešlo, smazáním v Macu nezmizí.
- **Ollama.** Ollama v tvém Macu, nebo jiná adresa, kterou zadáš, dostane jen to, co jí aplikace
  pošle na zápis.

## Připomínka hovoru

Aby ti připomněl, ať hovor nahraješ, sleduje Record Only, které aplikace zrovna používají
mikrofon. Pozná jen to, že aplikace jako prohlížeč nebo Zoom poslouchá, ne co slyší. Při tom
nečte názvy schůzek, jména účastníků, chat, titulky, odkazy ani historii prohlížeče, nic nikam
neposílá a nepoužívá žádné rozšíření prohlížeče. Připomínku hovoru vypneš v Nastavení.

## Obrazovka a Codex Computer History

Obrazovka se při hovoru nahrává, jen když to povolíš v macOS a v aplikaci řekneš „Povolit“. Video
zůstává u hovoru v tvém Macu.

Jestli máš v Macu Codex Computer History, přečte z něj Record Only po hovoru se záznamem obrazovky,
jaká okna a stránky byly během hovoru otevřené a na jaký text se klikalo. Co se psalo na
klávesnici, si nebere. Potřebuje k tomu plný přístup k disku, o který tě požádá průvodce, a když ho
nepovolíš, Record Only z něj nic nečte. I tohle zůstává u hovoru v tvém Macu.

## Kalendář

Record Only čte kalendáře v Macu, aby k hovoru doplnil jména lidí z pozvánky; macOS se na to
předem zeptá. Bere si jen události z doby hovoru, jejich název, čas a hosty, a čte je jen v Macu.

## Připomínky Apple

Jsou vypnuté. Když je zapneš, dává Record Only tvoje úkoly z hovorů do aplikace Připomínky. Odtud
se dostanou i do telefonu, pokud máš Připomínky v iCloudu.

## GitLab

Record Only s GitLabem pracuje jen přes tvůj vlastní program `glab`, a to až když ho nastavíš a u
projektu řekneš, kde jsou jeho issues. Přihlášení drží `glab`, aplikace ho nevidí. Issue založí jen
na tvůj pokyn a pošle do něj text, který předem uvidíš, a jestli necháš, i obrázek obrazovky z
hovoru.

## Přístup asistentů

Asistenti AI, třeba Claude Code nebo Codex, můžou s hovory pracovat přes příkaz `recordonly` nebo
přes MCP, a to jen v tomhle Macu: spojení s aplikací může otevřít jen tvůj účet. Žádný asistent to
spojení nepoužívá, dokud ho v průvodci nebo v Nastavení nepřidáš. Co si asistent z hovorů přečte,
může poslat svému poskytovateli; to řídí jeho pravidla.

## Zálohy před aktualizací

Než Record Only nainstaluje novou verzi, zálohuje se do složky Filmy › meetily-recording-backups v
tvém Macu: aplikaci a svoje data, bez stažených modelů. Nechává si poslední tři zálohy, starší dává
do Koše. Zálohy nikam neposílá.

## Změny a otázky

Když se tyhle zásady změní, nové budou tady a změní se i datum nahoře. S otázkami se obrať na toho,
kdo ti poslal odkaz na Record Only.
