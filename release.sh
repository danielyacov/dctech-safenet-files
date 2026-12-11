#!/usr/bin/env bash
# Create the next GitHub release vN (tag + title) and upload the APK as safenet.apk
set -euo pipefail

APK_SRC="/home/diy/chromium/src/out/Release/apks/ChromePublic.apk"
REPO="danielyacov/dctech-safenet-files"

[ -f "$APK_SRC" ] || { echo "APK not found: $APK_SRC" >&2; exit 1; }

# Tag number from the first argument: ./release.sh 5  ->  v5
N="${1:-}"
[[ "$N" =~ ^[0-9]+$ ]] || { echo "Usage: $0 <number>   (e.g. $0 5 creates v5)" >&2; exit 1; }
next="v$N"

# Copy APK under the name safenet.apk (asset name = file name)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cp "$APK_SRC" "$tmp/safenet.apk"

echo "Creating release $next ..."
gh release create "$next" "$tmp/safenet.apk" -R "$REPO" --title "$next" --notes ""
echo "Done: https://github.com/$REPO/releases/tag/$next"
