#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
COMMIT=7edc6466d543dbe9550f1283800960becb7e3ca6
CHECKSUM=cfe5f2b0cd81d0c51e1b056a8578c6bdf2168f4937ca09a62a25bd457bd3cd4a
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT
ARCHIVE="$WORK/opentubex.tar.gz"
if [ -n "${DENITUBE_ARCHIVE:-}" ]; then
  cp "$DENITUBE_ARCHIVE" "$ARCHIVE"
else
  curl --fail --location --retry 2 --max-time 180 \
    --output "$ARCHIVE" "https://codeload.github.com/OpenTubeX/OpenTubeX/tar.gz/$COMMIT"
fi
printf '%s  %s\n' "$CHECKSUM" "$ARCHIVE" | sha256sum --check -
mkdir "$WORK/source"
tar --extract --gzip --file="$ARCHIVE" --strip-components=1 --directory="$WORK/source"
cd "$WORK/source"
git apply --check --binary "$ROOT/denitube.patch"
git apply --binary "$ROOT/denitube.patch"
corepack pnpm install --frozen-lockfile --ignore-scripts
corepack pnpm run pack:pwa
mkdir -p "$ROOT/dist"
rm -rf "$ROOT/dist/web"
mv dist/web "$ROOT/dist/web"
echo 'DeniTube output is ready: dist/web'
