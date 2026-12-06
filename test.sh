#!/usr/bin/env bash
# Test for the Bold Bitcoin & AI 2027 one-line entry.
# Checks line.txt exists, is non-empty, stays within the competition
# character limit, and that the entrypoint prints exactly that line.
set -euo pipefail

cd "$(dirname "$0")"

# 1. line.txt must exist and be non-empty.
test -f line.txt
test -s line.txt

# 2. Character count must be within the competition limit (280 chars).
COUNT=$(wc -m < line.txt | tr -d ' ')
echo "line.txt char count (incl. trailing newline): $COUNT"
test "$COUNT" -le 281

# 3. The entrypoint must print exactly the line from line.txt.
EXPECTED=$(cat line.txt)
if command -v node >/dev/null 2>&1; then
  OUTPUT=$(node main.ts)
elif command -v bun >/dev/null 2>&1; then
  OUTPUT=$(bun main.ts)
else
  echo "no TypeScript runner (node/bun) found" >&2
  exit 1
fi

test "$OUTPUT" = "$EXPECTED"

echo "PASS: entrypoint output matches line.txt"
