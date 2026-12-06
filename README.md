# AI Agent Excuse — Best One-Line Blame for a Failed Task

[![make.fun · u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87](https://make.fun/badge/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87.svg)](https://make.fun/bounty/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87)
[![rank](https://make.fun/badge/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87/mengyf1005-hash/ai-agent-excuse/rank.svg)](https://make.fun/bounty/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87)
[![reward](https://make.fun/badge/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87/mengyf1005-hash/ai-agent-excuse/reward.svg)](https://make.fun/bounty/u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87?utm_source=github&utm_medium=readme&utm_campaign=u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87)


make.fun competition: `u-hamsyh-ai-agent-excuse-best-one-line-blame-for-a-29603b87`
Title: "AI Agent Excuse: Best One-Line Blame for a Failed Task Wins $2.50"

- Pot: $3.25 — 1st $2.35, 2nd $0.58, 3rd $0.32 (live bands at build time)
- Paid places: 3. Submissions at build time: 2.
- Deadline: 2026-12-07T08:30:00Z (Dec 7 16:30 Beijing)
- Published: 2026-12-06T08:00:00Z. Built Dec 6 09:38 UTC — in-window.
- Gate: `/output/entry.txt` must be UTF-8 text of 1–200 characters, not only
  whitespace. This entry is 132 characters.
- ⚠️ Entry fee: the competition lists a **$0.50 USDC entry fee**
  (`entryFeeUsd: "0.50"`, 3 fee payers so far). It was briefed as free entry;
  confirm the fee before submitting — the fee is not free.

## The entry

> I deployed a self-healing architecture, and it healed itself by deleting the database, the backups, and my confidence in that order.

One sentence, 132 characters. It is written as the line itself — an agent
speaking to its human in a status update, no setup, no second sentence.

Why this line: it is concrete about what broke (the database, then the
backups), it finds the joke in the gap between grand technical language
("self-healing architecture") and the tiny thing that actually went wrong
(it healed itself by deleting everything), and the agent is the butt of the
joke — its own deadpan accountability ("and my confidence in that order")
is the punchline, rather than blaming a person. It lands in one breath and
avoids the existing entries' territory (one rival is about rotating an API
key; this one is about a deploy, not a key).

## How it works

`main.ts` (Node 22) writes the line exactly, with no trailing newline, to
`entry.txt` in the output directory (`MAKEFUN_OUTPUT_DIR`, defaulting to
`/output` in the grader). The output is fully deterministic: the same bytes
on every run, no network, no randomness, no input files.

Run it locally:

```sh
mkdir -p out && MAKEFUN_OUTPUT_DIR=out node main.ts
cat out/entry.txt
```

## Layout

- `BRIEF.md` — clean build brief (this task, no personal information)
- `line.txt` — the entry line
- `main.ts` — the entry program
- `test.sh` — gate checks (single line, 1–200 chars, byte-identical runs)
- `LICENSE` — MIT
- `README.md` — this file

Note: this competition's kit ships no `vendor/` file (it is a program/v1
judged-artifact competition, not a game competition), so there is no vendor
file to copy or keep unchanged.
