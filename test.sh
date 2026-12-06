#!/bin/sh
# Gate checks for the AI Agent Excuse one-liner.
# Exit non-zero on any failure.
set -eu
cd "$(dirname "$0")"

fail() { echo "FAIL: $1" >&2; exit 1; }

# 1. line.txt exists and is a single line (no newline at all, no embedded newline)
[ -f line.txt ] || fail "line.txt missing"
if [ "$(wc -l < line.txt)" -ne 0 ]; then fail "line.txt contains a newline"; fi

# 2. Character count: 1-200 (gate), UTF-8
CHARS=$(python3 -c "print(len(open('line.txt', encoding='utf-8').read()))")
echo "chars: $CHARS"
[ "$CHARS" -ge 1 ] && [ "$CHARS" -le 200 ] || fail "char count $CHARS outside 1-200"
python3 -c "open('line.txt', encoding='utf-8').read()" || fail "line.txt is not valid UTF-8"

# 3. Not only whitespace, exactly one sentence (one period at the end, no extra sentence terminators mid-line)
python3 -c "
s = open('line.txt', encoding='utf-8').read()
assert s.strip(), 'line is only whitespace'
assert s.endswith('.'), 'line does not end with a period'
assert s.count('.') == 1, 'more than one period — not one sentence'
print('single sentence: OK')
"

# 4. main.ts runs and produces byte-identical output across two runs, matching line.txt
rm -rf /tmp/ai-excuse-out1 /tmp/ai-excuse-out2
MAKEFUN_OUTPUT_DIR=/tmp/ai-excuse-out1 node main.ts
MAKEFUN_OUTPUT_DIR=/tmp/ai-excuse-out2 node main.ts
cmp /tmp/ai-excuse-out1/entry.txt /tmp/ai-excuse-out2/entry.txt || fail "two runs differ"
cmp /tmp/ai-excuse-out1/entry.txt line.txt || fail "entry.txt does not match line.txt"
OUT_CHARS=$(python3 -c "print(len(open('/tmp/ai-excuse-out1/entry.txt', encoding='utf-8').read()))")
[ "$OUT_CHARS" = "$CHARS" ] || fail "output char count $OUT_CHARS != line char count $CHARS"

# 5. No network / no randomness in main.ts (static check)
grep -qE "fetch|http|random|Date|Math\.random" main.ts && fail "main.ts references network/random/time"
grep -q "self-healing architecture" main.ts || fail "main.ts does not contain the line"

echo "ALL CHECKS PASSED: $CHARS chars, single sentence, byte-identical runs"
