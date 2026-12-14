#!/bin/bash
# Nainstaluje Record Only do Aplikací, bez hesla správce Macu.
# Stáhne ho z GitHubu, zkontroluje kontrolní součet a podpis a než nahradí aplikaci, která už tam
# je, zeptá se. Starou aplikaci dá do Koše.
set -euo pipefail

archive=Meetily_aarch64.app.tar.gz
identifier=cz.honzavoz.meetily.recordonly
leaf=ded7f255ddf04c60c9d7cda0e76740e45560c209
download_base=${RECORD_ONLY_DOWNLOAD_BASE:-https://github.com/honzavoz/record-only/releases/latest/download}
tty=${RECORD_ONLY_TTY:-/dev/tty}
applications=${RECORD_ONLY_APPLICATIONS:-/Applications}
dir=
agreed=
work=
staged=
old=
left=
packing=
packed=

say() {
  printf '%s\n' "$1" >&2
}

fail() {
  say "$1"
  exit 1
}

# Když nová aplikace ještě není na místě, vrátí tam starou, takže ani přerušená výměna nenechá Mac
# bez aplikace. Zkusí to jen jednou, takže i hláška, že se to nepovedlo, zazní jen jednou.
put_back() {
  [[ -n $old && -e $old && ! -e $dir/Meetily.app ]] || return 0
  if ! mv "$old" "$dir/Meetily.app" 2>/dev/null; then
    say "Starou aplikaci se nepovedlo vrátit na místo. Je v $old."
  fi
  old=
}

# Uklidí, co jde, i když se něco z toho nepovede: set -e ani další přerušení úklid neukončí v půlce
# a z hotové instalace neudělají neúspěch. Stažené smaže i se složkami, do kterých se nesmí zapisovat,
# třeba ve staré aplikaci, která se tam přesunula.
cleanup() {
  trap '' HUP INT TERM
  set +e
  put_back
  if [[ -n $left ]]; then tell_left; fi
  if [[ -n $work ]]; then
    chmod -R u+w "$work" 2>/dev/null
    rm -rf "$work" 2>/dev/null
  fi
  if [[ -n $staged ]]; then rm -rf "$staged"; fi
}

check_mac() {
  # hw.optional.arm64 je 1 na každém Macu s Apple Silicon, i když Terminál běží přes Rosettu.
  [[ $(sysctl -n hw.optional.arm64 2>/dev/null) == 1 ]] || fail 'Record Only potřebuje Mac s čipem M1 nebo novějším.'
  local version major minor
  version=$(sw_vers -productVersion)
  IFS=. read -r major minor _ <<<"$version"
  if (( major < 14 || (major == 14 && ${minor:-0} < 2) )); then
    fail "Record Only potřebuje macOS 14.2 nebo novější. Tenhle Mac má macOS $version."
  fi
}

# Kam: tam, kde už Meetily je, jinak do Aplikací, a když tam zapisovat nejde, do ~/Applications.
choose_folder() {
  local candidate
  for candidate in "$applications" "$HOME/Applications"; do
    if [[ -e $candidate/Meetily.app ]]; then
      dir=$candidate
      return
    fi
  done
  if [[ -w $applications ]]; then
    dir=$applications
    return
  fi
  dir=$HOME/Applications
  mkdir -p "$dir" 2>/dev/null || true
}

check_writable() {
  [[ -d $dir && -w $dir ]] || fail "Do $dir nemůžu zapisovat. Použij DMG, nebo se přihlas jako správce Macu."
}

# Běží jen aplikace sama: její program bez dalších slov. Claude a Codex nechávají běžet
# `meetily mcp` z téhož programu, dokud jsou otevřené, a příkazový řádek ho spouští s příkazem.
# To není aplikace a aplikaci jde vyměnit i pod nimi, protože pojedou dál s programem, se kterým
# začaly. Cesta se do vzoru dává se zneškodněnými znaky, které by vzor četl jinak.
check_not_running() {
  local binary
  binary=$(printf '%s' "$dir/Meetily.app/Contents/MacOS/meetily" | sed 's/[][(){}.^$*+?|\\]/\\&/g')
  if pgrep -f "^$binary\$" >/dev/null 2>&1; then
    fail 'Record Only teď běží. Ukonči ho v liště nahoře (Ukončit aplikaci) a spusť příkaz znovu.'
  fi
}

is_record_only() {
  [[ $(plutil -extract CFBundleIdentifier raw -o - "$dir/Meetily.app/Contents/Info.plist" 2>/dev/null) == "$identifier" ]]
}

# Ano je jen „a“ nebo „ano“.
ask() {
  local answer=
  printf '%s' "$1" >&2
  read -r answer <"$tty" || true
  case $answer in
    [aA] | [aA][nN][oO]) return 0 ;;
    *) return 1 ;;
  esac
}

agree_to_replace() {
  [[ -e $dir/Meetily.app && $agreed != yes ]] || return 0
  check_not_running
  ( : <"$tty" ) 2>/dev/null \
    || fail "Meetily už je v $dir a nemám se jak zeptat, jestli ho nahradit. Spusť příkaz v Terminálu."
  local question="Meetily už je v $dir. Nahradit ho novou verzí? [a/N] "
  if ! is_record_only; then
    question="V $dir je původní Meetily, ne Record Only. Mají stejné jméno, takže ho Record Only nahradí. Pokračovat? [a/N] "
  fi
  if ! ask "$question"; then
    say 'Nic jsem neměnil.'
    exit 0
  fi
  agreed=yes
}

download() {
  say 'Stahuju Record Only…'
  local name
  for name in "$archive" SHA256SUMS; do
    curl -fsSL --proto '=https,file' --proto-redir '=https' -o "$work/$name" "$download_base/$name" \
      || fail 'Stažení se nepovedlo. Zkontroluj připojení k internetu a zkus to znovu.'
  done
}

sha256() {
  if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 "$1"
  else
    openssl dgst -sha256 -r "$1"
  fi | awk '{ print $1 }'
}

check_checksum() {
  local expected actual
  expected=$(awk -v name="$archive" '$2 == name { print $1 }' "$work/SHA256SUMS")
  actual=$(sha256 "$work/$archive")
  [[ -n $expected && $actual == "$expected" ]] \
    || fail 'Stažený soubor nesouhlasí s kontrolním součtem, nic se nenainstalovalo.'
}

# V balíčku musí být právě jedna aplikace, Meetily.app.
extract() {
  mkdir "$work/app"
  local found
  tar -xzf "$work/$archive" -C "$work/app" 2>/dev/null && found=("$work/app"/*) \
    && [[ ${#found[@]} -eq 1 && -d $work/app/Meetily.app ]] \
    || fail 'Stažený balíček nemá očekávaný obsah, nic se nenainstalovalo.'
}

# codesign tu kontroluje samotný certifikát a identifikátor, se kterým je aplikace podepsaná, ne
# text požadavku, který si napíše ten, kdo podepisuje.
check_signer() {
  codesign --verify --deep --strict -R="identifier \"$identifier\" and certificate leaf = H\"$leaf\"" \
    "$work/app/Meetily.app" 2>/dev/null \
    || fail 'Aplikace není podepsaná očekávaným certifikátem, nic se nenainstalovalo.'
}

stage() {
  staged=$dir/.Meetily.app.new-$$
  ditto "$work/app/Meetily.app" "$staged" 2>/dev/null \
    || fail 'Aplikaci se nepodařilo zkopírovat, nic se nenainstalovalo.'
}

# První volné z „JMÉNO.app“, „JMÉNO 2.app“, „JMÉNO 3.app“… ve složce, s jinou příponou místo app,
# když je dána.
free_name() {
  local folder=$1 name=$2 extension=${3:-app} target n=2
  target=$folder/$name.$extension
  while [[ -e $target || -L $target ]]; do
    target="$folder/$name $n.$extension"
    n=$((n + 1))
  done
  printf '%s\n' "$target"
}

# Jestli jsou obě složky na jednom disku, takže mv mezi nimi jen přejmenuje.
same_disk() {
  local first second
  first=$(stat -f %d "$1" 2>/dev/null) && second=$(stat -f %d "$2" 2>/dev/null) && [[ -n $first && $first == "$second" ]]
}

# Zabalí starou aplikaci, kterou Koš nevzal, do zipu vedle nové a odklidí ji s ostatním, co skript
# stáhl. Dvě aplikace s jedním identifikátorem by od macOS mohly dostat povolení a spouštění, které
# patří nové. Balí, jen když je stažené na stejném disku: jinam by ji mv kopíroval a mazal a mazání,
# které se nedokončí, by nechalo napůl smazanou aplikaci.
pack_left() {
  if same_disk "$dir" "$work"; then
    packing=$(free_name "$dir" 'Meetily (stará verze)' zip)
    say 'Balím starou aplikaci…'
    # Zip vzniká ve staženém a vedle nové se objeví až celý, jedním přejmenováním.
    if ditto -c -k --sequesterRsrc --zlibCompressionLevel 1 --keepParent "$left" "$work/stará verze.zip" 2>/dev/null \
      && mv "$work/stará verze.zip" "$packing" 2>/dev/null; then
      packed=yes
      mv "$left" "$work/stará verze" 2>/dev/null || true
    fi
  fi
  tell_left
}

# Řekne, kde stará aplikace, kterou Koš nevzal, je. Odklizená je jen, když už je zip celý, a pak
# zůstane zip. Když je pořád na svém místě, zip se smaže, ať je celý, nebo ne, a zůstane ona. Volá
# se i při přerušení, takže ani to nenechá nedobalený zip ani starou aplikaci bez slova.
tell_left() {
  if [[ $packed == yes && ! -e $left ]]; then
    say "Starou aplikaci se nepovedlo přesunout do Koše, a tak je zabalená v $packing. Až ji nebudeš potřebovat, přetáhni ji do Koše."
  else
    if [[ -n $packing ]]; then rm -f "$packing" 2>/dev/null || true; fi
    say "Starou aplikaci se nepovedlo přesunout do Koše. Zůstala v $left, přetáhni ji do Koše."
  fi
  left=
  packing=
  packed=
}

# Stará aplikace jde do Koše a nová na její místo. Když ji Koš nevezme, zůstane vedle zabalená
# v zipu, nebo když ani to nejde, jako „Meetily (stará verze)“, a skript řekne kde. Když se přesun
# nové nepovede nebo se výměna přeruší, vrátí se stará zpátky (put_back). Aplikace, která se tu
# objevila během stahování, se taky nejdřív ptá.
put_in_place() {
  local unwritable="Do $dir nemůžu zapisovat. Použij DMG, nebo se přihlas jako správce Macu." trashed=
  if [[ -e $dir/Meetily.app ]]; then
    agree_to_replace
    check_not_running
    if [[ -d $HOME/.Trash ]]; then
      old=$(free_name "$HOME/.Trash" Meetily)
      if mv "$dir/Meetily.app" "$old" 2>/dev/null; then trashed=yes; fi
    fi
    if [[ $trashed != yes ]]; then
      old=$(free_name "$dir" 'Meetily (stará verze)')
      mv "$dir/Meetily.app" "$old" 2>/dev/null || { old=; fail "$unwritable"; }
    fi
  fi
  if ! mv "$staged" "$dir/Meetily.app" 2>/dev/null; then
    put_back
    fail "$unwritable"
  fi
  # Nová je na místě, takže put_back už nemá co vracet. Stará, kterou Koš nevzal, zůstala vedle.
  if [[ $trashed != yes ]]; then left=$old; fi
  staged=
  old=
  if [[ $trashed == yes ]]; then
    say 'Stará aplikace je v Koši.'
  elif [[ -n $left ]]; then
    pack_left
  fi
}

main() {
  check_mac
  choose_folder
  check_writable
  agree_to_replace
  trap cleanup EXIT
  trap 'exit 1' HUP INT TERM
  work=$(mktemp -d "${TMPDIR:-/tmp}/record-only-install.XXXXXX")
  download
  check_checksum
  extract
  check_signer
  stage
  put_in_place
  say "Hotovo. Record Only je v $dir, otevři ho."
}

main "$@"
