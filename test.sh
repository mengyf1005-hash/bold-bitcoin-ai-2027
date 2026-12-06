#!/usr/bin/env bash
# Test for the Bold Bitcoin & AI 2027 one-line entry.
# Checks that main.ts creates entry.txt, that it matches line.txt
# byte for byte, and that the line stays within the 180-char limit.
set -euo pipefail

cd "$(dirname "$0")"

WORKDIR="/tmp/bb-ai-test-out"
rm -rf "$WORKDIR"

MAKEFUN_OUTPUT_DIR="$WORKDIR" node main.ts

ENTRY="$WORKDIR/entry.txt"
if [ ! -f "$ENTRY" ]; then
  echo "FAIL: $ENTRY was not created"
  exit 1
fi

if ! cmp -s "$ENTRY" line.txt; then
  echo "FAIL: entry.txt differs from line.txt"
  diff <(od -c "$ENTRY") <(od -c line.txt) || true
  exit 1
fi

# Character count of the line itself (trailing newline excluded).
# Counted in code points via node so the em dash counts as one char.
CHAR_COUNT="$(node -e 'const s = require("node:fs").readFileSync("line.txt", "utf8").replace(/\n$/, ""); console.log([...s].length)')"
if [ "$CHAR_COUNT" -gt 180 ]; then
  echo "FAIL: line is $CHAR_COUNT chars, over the 180-char limit"
  exit 1
fi

echo "PASS: entry.txt created, byte-identical to line.txt, $CHAR_COUNT chars (limit 180)"
