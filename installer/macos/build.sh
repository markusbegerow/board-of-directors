#!/usr/bin/env bash

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
DIST="$ROOT/dist"
VERSION="$(tr -d '[:space:]' < "$ROOT/VERSION")"

if [[ ! "$VERSION" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    echo "Invalid version: $VERSION" >&2
    exit 1
fi

ARCHIVE="$DIST/board-of-directors-$VERSION.zip"
OUTPUT="$DIST/Board-of-Directors-$VERSION-macos.pkg"

TEMP="$(mktemp -d)"

trap 'rm -rf "$TEMP"' EXIT

cd "$ROOT"

python3 scripts/package_release.py

test -f "$ARCHIVE"

unzip -q "$ARCHIVE" -d "$TEMP"

PAYLOAD="$TEMP/board-of-directors"

test -d "$PAYLOAD/.agents"
test -d "$PAYLOAD/.claude"
test -d "$PAYLOAD/.opencode"
test -s "$PAYLOAD/LICENSE"
test -s "$PAYLOAD/THIRD_PARTY_NOTICES.md"
test -s "$PAYLOAD/VERSION"

pkgbuild \
    --root "$PAYLOAD" \
    --identifier "de.markus-begerow.board-of-directors" \
    --version "$VERSION" \
    --install-location "/Library/Application Support/Board of Directors" \
    "$OUTPUT"

test -s "$OUTPUT"

echo "Installer created successfully:"
echo "$OUTPUT"
