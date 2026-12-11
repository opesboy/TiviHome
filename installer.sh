#!/bin/sh
# TiviHome - OpesBoy. Leave Enigma2 running so the Web terminal can return.
set -eu
umask 077
fail() { echo "[ERROR] $*" >&2; exit 1; }
[ "$(id -u)" = 0 ] || fail "Run as root."
BASE=https://raw.githubusercontent.com/opesboy/TiviHome/main
PKG=enigma2-plugin-extensions-tivihome
PLUGIN=/usr/lib/enigma2/python/Plugins/Extensions/TiviHome/plugin.py
TMP=$(mktemp -d /tmp/tivihome.XXXXXX) || fail "Cannot create temporary directory"
trap 'rm -rf "$TMP"' EXIT
trap 'exit 1' HUP INT TERM
dl() {
    wget -q -T 12 -O "$2" "$1" && [ -s "$2" ] && return 0
    curl -q -fsS --max-time 15 -o "$2" "$1" && [ -s "$2" ] && return 0
    fail "Download failed: $1"
}
echo "TiviHome installer - OpesBoy"
if command -v opkg >/dev/null 2>&1; then
    EXT=ipk
    STATUS=$(opkg status "$PKG" 2>/dev/null || :)
elif command -v dpkg >/dev/null 2>&1; then
    EXT=deb
    STATUS=$(dpkg -s "$PKG" 2>/dev/null || :)
else
    fail "No opkg or dpkg."
fi
META="$TMP/update.json"
dl "$BASE/update.json?t=$(date +%s)" "$META"
VER=$(sed -n 's/.*"version":[ ]*"\([0-9][0-9.]*\)".*/\1/p' "$META" | head -n1)
REV=$(sed -n 's/.*"revision":[ ]*\([0-9][0-9]*\).*/\1/p' "$META" | head -n1)
[ -n "$VER" ] && [ -n "$REV" ] || fail "Invalid update.json"
if [ -r "$PLUGIN" ] && printf '%s\n' "$STATUS" | grep -q '^Status: .* installed$'; then
    CURRENT=$(sed -n 's/^REVISION *= *\([0-9][0-9]*\).*/\1/p' "$PLUGIN" | head -n1)
    if [ -n "$CURRENT" ] && [ "$CURRENT" -ge "$REV" ]; then
        echo "[OK] TiviHome r$CURRENT already installed. No changes."
        exit 0
    fi
fi
SHA=$(awk -F'"' -v ext="$EXT" '$2==ext {s=1;next} s && /}/ {exit} s && $2=="sha256" {print $4;exit}' "$META")
[ "${#SHA}" = 64 ] || fail "Missing SHA-256"
command -v sha256sum >/dev/null 2>&1 || fail "sha256sum required"
FILE="${PKG}_${VER}_all.$EXT"
dl "$BASE/$FILE?sha=$SHA" "$TMP/$FILE"
GOT=$(sha256sum "$TMP/$FILE") || fail "Checksum failed"
[ "${GOT%% *}" = "$SHA" ] || fail "SHA-256 mismatch"
if [ "$EXT" = ipk ]; then
    opkg install "$TMP/$FILE" || fail "opkg failed"
else
    dpkg --refuse-downgrade -i "$TMP/$FILE" || fail "dpkg failed"
fi
grep -Eq "^REVISION *= *$REV([^0-9]|$)" "$PLUGIN" || fail "Installed revision not confirmed"
echo "[OK] TiviHome $VER r$REV installed. Restart Enigma2 GUI manually."
