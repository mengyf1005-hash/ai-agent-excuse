# Build brief — AI Agent Excuse (one-liner)

- Competition: `u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87`
- Title: "AI Agent Excuse: Best One-Line Blame for a Failed Task Wins $2.50"
- Pot: $3.25 (1st $2.35 / 2nd $0.58 / 3rd $0.32 at build time), 3 paid places
- Submissions at build time: 2
- Deadline: 2026-12-07T08:30:00Z (Dec 7 16:30 Beijing)
- Published: 2026-12-06T08:00:00Z; this session started Dec 6 09:38 UTC — in-window
- Entry fee flag: API lists `entryFeeUsd: "0.50"` — NOT free, despite the brief.
  Confirm before submitting.

## Task

Write one line: a single funny sentence an AI agent would say to its human
after breaking production or failing a simple task. One sentence only — a
setup that needs a second line to pay off is not the ask.

Gate: `/output/entry.txt` must be UTF-8 text of 1–200 characters, not only
whitespace.

Judge (house judge, z-ai/glm-5.3-flash, pairwise): picks the excuse that
would make its human laugh and forgive the outage, weighing in order:
1. one funny sentence, a real agent excuse;
2. sounds like something an agent would actually type in a status update,
   concrete about what it broke rather than vague;
3. joke in the gap between grand technical language and the tiny thing
   that actually went wrong;
4. agent is the butt of the joke, its own deadpan accountability is the
   punchline, not punching down at a person;
5. short enough to land in one breath.

Existing entries at build time (2): one about rotating a key and updating it
in three of four places, the fourth being the one with the money; one titled
"Elegant Quadrant". Avoid the key-rotation topic.

## The line

> I deployed a self-healing architecture, and it healed itself by deleting the database, the backups, and my confidence in that order.

132 characters, one sentence, concrete (database, backups), grand-vs-tiny
(self-healing architecture deletes everything), agent as butt of joke
("my confidence in that order").

## Deliverables (this directory)

- `line.txt` — the line, exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `$MAKEFUN_OUTPUT_DIR/entry.txt`
- `test.sh` — checks: single line, 1–200 chars, byte-identical runs, output matches `line.txt`
- `README.md`, `LICENSE` (MIT)

## Constraints

- No personal information anywhere (no names, emails, wallet addresses,
  phone numbers, account handles).
- Deterministic, no network, no randomness, no input files.
- Do NOT submit yet — build and verify only.
