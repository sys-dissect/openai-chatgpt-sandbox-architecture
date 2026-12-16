#!/usr/bin/env bash
# Inspect the retained Tailcat archive without executing its binaries.
set -u
ARCHIVE="$(cd "$(dirname "$0")/.." && pwd)/inputs/tailcat-linux-amd64.tar.gz"
[ -f "$ARCHIVE" ] || { echo "Missing archive: $ARCHIVE" >&2; exit 1; }
printf '\n===== archive SHA-256 =====\n'
sha256sum "$ARCHIVE"
printf '\n===== archive listing =====\n'
tar -tzf "$ARCHIVE" | head -80
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
tar -xzf "$ARCHIVE" -C "$TMP"
printf '\n===== binary file identification =====\n'
find "$TMP" -type f -exec file {} \;
printf '\n===== Go build metadata (if go tool available) =====\n'
if command -v go >/dev/null 2>&1; then
  find "$TMP" -type f -name 'tailcat*' -exec sh -c 'echo "--- $1"; go version -m "$1" 2>&1 | head -80' sh {} \;
else
  echo 'go tool unavailable; skipped build metadata extraction'
fi
