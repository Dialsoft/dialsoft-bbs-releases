#!/bin/sh
# ---------------------------------------------------------------------------
# tools/latest.sh - writes <MOD>/latest.json for every module in dist/.
#
# dialsoft.com reads these files to show the newest version on the DIAL2FA
# and DIALCRSH pages and to send its download buttons (/download/dial2fa,
# /download/dial2fa-zip, ...) to the newest file.  Run by publish.yml after
# the GitHub releases exist, so every link in the file already works.
#
# The newest version is the highest dist/<MOD>-v<X.Y> folder (version sort,
# so v0.16 beats v0.9).  The date comes from that version's heading in
# <MOD>/RELEASE_NOTES.md ("## v0.16 (2026-12-20) ...").
# By Marc (Dialsoft) and Claude (Anthropic AI).
# ---------------------------------------------------------------------------
set -e
REPO=Dialsoft/dialsoft-bbs-releases
cd "$(dirname "$0")/.."
for MOD in $(ls dist | sed -n 's/^\(.*\)-v[0-9][0-9.]*$/\1/p' | sort -u); do
  TAG=$(ls -d dist/"$MOD"-v* | xargs -n1 basename | sort -V | tail -1)
  VER=${TAG#"$MOD"-v}
  D=dist/$TAG
  DATE=$(sed -n "s/^## v$VER (\([0-9-]*\)).*/\1/p" "$MOD/RELEASE_NOTES.md" 2>/dev/null | head -1)
  DESC=$(sed -n 's/^> //p' "$MOD/RELEASE_NOTES.md" 2>/dev/null | head -1)
  U="https://github.com/$REPO/releases/download/$TAG"
  mkdir -p "$MOD"
  cat > "$MOD/latest.json" <<JSON
{
  "name": "$MOD",
  "description": "$DESC",
  "version": "$VER",
  "tag": "$TAG",
  "published": "$DATE",
  "setup": "$U/$TAG-Setup.exe",
  "setup_size": $(wc -c < "$D/$TAG-Setup.exe"),
  "zip": "$U/$TAG.zip",
  "zip_size": $(wc -c < "$D/$TAG.zip"),
  "release": "https://github.com/$REPO/releases/tag/$TAG",
  "notes": "https://raw.githubusercontent.com/$REPO/main/$MOD/RELEASE_NOTES.md",
  "install": "https://raw.githubusercontent.com/$REPO/main/$MOD/INSTALL.TXT"
}
JSON
  echo "$MOD/latest.json -> v$VER"
done
