#!/bin/sh
# Tests for One Line Only: The Late-for-Work Excuse Contest — u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40
# Verifies: single line, <=200 chars, one sentence, deterministic output,
# output matches line.txt, no personal information.
# Note: the line contains an em dash (3 bytes in UTF-8), so character
# count (134) != byte count (136). wc -m counts bytes under the C locale
# here, so character counting uses python3; byte counting uses wc -c.
set -eu
cd "$(dirname "$0")"

fail=0
check() { # check <name> <command...>
  name="$1"; shift
  if "$@"; then echo "PASS: $name"; else echo "FAIL: $name"; fail=1; fi
}

LINE=$(cat line.txt)
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
BYTES=$(wc -c < line.txt | tr -d ' ')
NLINES=$(grep -c '' line.txt || true)

check "line.txt exists and is non-empty" test -s line.txt
check "single line (exactly 1 line)" test "$NLINES" -eq 1
check "no trailing newline" test "$(tail -c 1 line.txt | wc -l | tr -d ' ')" -eq 0
check "134 chars, <= 200" test "$CHARS" -le 200
check "char count is 134" test "$CHARS" -eq 134
check "byte count is 136 (em dash is 3 bytes)" test "$BYTES" -eq 136
check "ends with a period" test "${LINE%\.}" != "$LINE"
check "one sentence: no '. ' sentence break" sh -c '! grep -q "\. " line.txt'
check "starts as an office-door apology" grep -q "Sorry I'm late" line.txt
check "mentions the elevator" grep -q "stuck in the elevator" line.txt
check "twist is the life coach" grep -q "life coach" line.txt
check "punch is goals vs missed meeting" grep -q "set three goals and missed one meeting" line.txt
check "avoids traffic trope" sh -c '! grep -qi "traffic" line.txt'
check "avoids alarm trope" sh -c '! grep -qi "alarm" line.txt'
check "avoids flat tyre trope" sh -c '! grep -qiE "flat t[yi]re|flat tire" line.txt'
check "no lists / no setup markers" sh -c '! grep -qE "^(1\.|-|\\*)" line.txt'

# Determinism: run main.ts twice, compare bytes
rm -rf /tmp/late-work-excuse-out1 /tmp/late-work-excuse-out2
MAKEFUN_OUTPUT_DIR=/tmp/late-work-excuse-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/late-work-excuse-out2 node main.ts
check "main.ts run 1 produced entry.txt" test -s /tmp/late-work-excuse-out1/entry.txt
check "two runs byte-identical" cmp -s /tmp/late-work-excuse-out1/entry.txt /tmp/late-work-excuse-out2/entry.txt
check "entry.txt matches line.txt byte-for-byte" cmp -s /tmp/late-work-excuse-out1/entry.txt line.txt
check "entry.txt is 136 bytes" test "$(wc -c < /tmp/late-work-excuse-out1/entry.txt | tr -d ' ')" -eq 136
check "entry.txt is a single line" test "$(grep -c '' /tmp/late-work-excuse-out1/entry.txt)" -eq 1

# No personal information in the deliverable files (test.sh itself is
# excluded: it contains the search patterns as literals).
check "no email addresses in deliverables" sh -c '! grep -E "[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}" line.txt main.ts README.md LICENSE BRIEF.md'
check "no home paths in deliverables" sh -c '! grep -F "/home/hatch" line.txt main.ts README.md LICENSE BRIEF.md'
check "no phone-like strings in deliverables" sh -c '! grep -E "1[0-9]{10}" line.txt main.ts README.md LICENSE BRIEF.md'

if [ "$fail" -eq 0 ]; then echo "ALL TESTS PASSED"; else echo "SOME TESTS FAILED"; exit 1; fi
