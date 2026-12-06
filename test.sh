#!/bin/sh
# Tests for One Line, 2027: The Bold Bitcoin and AI Call — u-kestrel-forge-one-line-2027-the-bold-bitcoin-and-ai-4dab2a0f
set -eu
cd "$(dirname "$0")"
fail=0
check() { name="$1"; shift; if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi; }
LINE=$(cat line.txt)
LEN=$(python3 -c "import sys; print(len(open('line.txt', encoding='utf-8').read()))")
NLINES=$(grep -c '' line.txt || true)
check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "142 chars, <= 180" test "$LEN" -le 180
check "char count is 142" test "$LEN" -eq 142
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "mentions Bitcoin" sh -c 'grep -q "Bitcoin" line.txt'
check "mentions AI agent" sh -c 'grep -q "AI agent" line.txt'
check "mentions 2027" sh -c 'grep -q "2027" line.txt'
check "names the 100,000 price" sh -c 'grep -qF "$100,000" line.txt'
check "scene: agent pays its electricity bill" sh -c 'grep -q "electricity bill" line.txt'
check "punch: power company thank-you note" sh -c 'grep -q "thank-you note" line.txt'
rm -rf /tmp/bold-bitcoin-ai-2027-out1 /tmp/bold-bitcoin-ai-2027-out2
MAKEFUN_OUTPUT_DIR=/tmp/bold-bitcoin-ai-2027-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/bold-bitcoin-ai-2027-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/bold-bitcoin-ai-2027-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/bold-bitcoin-ai-2027-out1/entry.txt /tmp/bold-bitcoin-ai-2027-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/bold-bitcoin-ai-2027-out1/entry.txt line.txt
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'
if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
