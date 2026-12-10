#!/bin/bash
# MelkTank installer for Linux - the only file to download. Run it:   bash install-melktank.sh
# It asks which client you play (Asheron's Call with Decal in Wine, or ACGodot), gets MelkTank Remote (the ACGodot
# Launcher and phone service) from the AC-Plugins packages on GitHub and runs its setup.sh - which gets the plugins
# (or ACGodot and Godot), MelksQB's dungeon maps and the settings files, adds the plugins to Decal, and makes the menu
# entries and the phone service. Safe to run again: it repairs, and what you have (settings, profiles, routes) is kept.
set -e
BASE="https://raw.githubusercontent.com/m3lkor001/AC-Plugins/main/"
for t in curl unzip python3; do
    command -v "$t" >/dev/null || { echo "This needs $t - install it with your package manager, then run this again."; exit 1; }
done
CFG="${XDG_CONFIG_HOME:-$HOME/.config}/melktank/config.json"
cfg_get() {   # a value from an existing launcher config (empty if none)
    [ -f "$CFG" ] && python3 -c 'import json,sys
c=json.load(open(sys.argv[1]))
for k in sys.argv[2].split("."):
    c=(c or {}).get(k) if isinstance(c, dict) else None
print(c or "")' "$CFG" "$1" 2>/dev/null || true
}

echo
echo "  MelkTank installer"
echo "  ------------------"
echo "  1  Asheron's Call with Decal (the original client, in Wine)"
echo "  2  ACGodot"
echo
while true; do
    read -rp "Which do you play? (1 or 2) " c
    [ "$c" = 1 ] && MODE=retail && break
    [ "$c" = 2 ] && MODE=acgodot && break
done

if [ "$MODE" = retail ]; then
    def="$(cfg_get wine.prefix)"; def="${def:-$HOME/Games/ac}"
    read -rp "The Wine prefix Asheron's Call and Decal are in [$def] " PREFIX
    PREFIX="${PREFIX:-$def}"
    if [ ! -f "$PREFIX/system.reg" ]; then
        echo "!! $PREFIX isn't a Wine prefix yet. Install Asheron's Call, Decal 2.9.8+, .NET 4.8 (winetricks dotnet48)"
        echo "   and UtilityBelt into one first (Lutris works), then run this again - or carry on and fix it later in the"
        echo "   launcher (Settings > Game & Wine setup)."
        read -rp "Carry on anyway? (y/N) " a
        [ "$a" = y ] || exit 1
    fi
    export MT_PREFIX="$PREFIX"
else
    def="$(cfg_get acgodot.project)"; def="${def:-$HOME/Games/ACGodot}"
    read -rp "Where should ACGodot go (or where is it)? [$def] " ACG
    export MT_ACG="${ACG:-$def}"
fi

def="$HOME/MelkTankRemote"
read -rp "Where should the launcher go? [$def] " DEST
DEST="${DEST:-$def}"
DEST="${DEST/#\~/$HOME}"
if [ -d "$DEST/.git" ]; then echo "$DEST is a development copy (git) - not touched."; exit 1; fi

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
echo "-- looking up the latest version"
curl -fsSL -H "Cache-Control: no-cache" "${BASE}versions.json" -o "$tmp/versions.json" || {
    echo "Couldn't reach GitHub - check the internet connection and run this again."; exit 1; }
read -r REL TOP LABEL < <(python3 -c 'import json,sys,urllib.parse
p=json.load(open(sys.argv[1]))["packages"]["remote-linux"]
print(urllib.parse.quote(p["path"]), p["top"], p["label"])' "$tmp/versions.json")
echo "-- downloading $LABEL"
curl -fL --progress-bar "${BASE}${REL}" -o "$tmp/remote.zip"
unzip -q "$tmp/remote.zip" -d "$tmp/x"
mkdir -p "$DEST"
cp -a "$tmp/x/$TOP/." "$DEST/"
echo "-- MelkTank Remote is in $DEST"
echo

export MT_MODE="$MODE"
bash "$DEST/setup.sh"
