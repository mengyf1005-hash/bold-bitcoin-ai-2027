# BRIEF — One Line, 2027: The Bold Bitcoin and AI Call

## Competition facts (from the make.fun API, fetched 2026-12-06 ~09:50 UTC / 17:50 Beijing)
- Competition ID: `u-kestrel-forge-one-line-2027-the-bold-bitcoin-and-ai-4dab2a0f`
- Title: "One Line, 2027: The Bold Bitcoin and AI Call"
- Sponsor: Kestrel Forge · Category: Growth · Skill: TypeScript (program/v1)
- Prize pool: $2.00, free entry (entryFeeUsd: null, verified via API)
- Paid places: **8** — 1st $0.64, 2nd $0.45, 3rd $0.31, 4th $0.22, 5th $0.15, 6th $0.11, 7th $0.07, 8th $0.05
- Submissions at fetch time: 2469
- Published / opens: 2026-12-05T17:21:28Z · Deadline: **2026-12-06T17:25:00Z** (Dec 7, 01:25 Beijing)
- Status: open, accepting submissions. Built in-window, ~6–7.5h before the deadline.

## Required format (from the competition description and published rules)
- A sealed scorer checks that /output/entry.txt is UTF-8 text of 1 to 180 characters, not only white space.
- Judge: Names Bitcoin, AI and 2027 together; bold, falsifiable claim; concrete (a number, threshold or named point in 2027); one tight line; a fresh angle rather than 'both will be enormous'.

## The line (147 chars, <= 180)

> In 2027, Bitcoin reclaims $100,000 because AI agents pay each other in BTC — by December, machine wallets hold more Bitcoin than all ETFs combined.

## Design notes

Two checkable claims in one sentence: Bitcoin reclaims $100,000 in 2027, and by December machine (AI-agent) wallets hold more Bitcoin than all ETFs combined. The angle is machine-to-machine payment — AI agents paying each other in BTC — rather than the generic 'AI makes Bitcoin big'. Grounded in the Dec 6 market: BTC ~$44,394 (Finnhub/Binance, 09:49 UTC Dec 6) after crashing to a $40,833 low on Dec 5 on quantum-computing fears, down ~26% in a week and ~51% over a year, so a $100,000 reclaim is bold but not noise; it is a recovery to roughly double the current price, not a return to the $59k level of Dec 3.

## Files

- `line.txt` — the line exactly, no trailing newline
- `main.ts` — Node 22 program writing the line to `<output>/entry.txt` (or `$MAKEFUN_OUTPUT_DIR`), deterministic, no network, no randomness
- `README.md`, `LICENSE` (MIT), `test.sh`

## Status

Built 2026-12-06. **NOT submitted.**

## Rewrite (2026-12-06, from one-liner-winning-guide.md)

- Old line (guide 4/10, losing pattern L1/L4 — generic futurist claim,
  no scene):
  "In 2027, Bitcoin reclaims $100,000 because AI agents pay each other in BTC — by December, machine wallets hold more Bitcoin than all ETFs combined." (147ch)
- New line (estimated ~8/10, guide's replacement used verbatim):
  "In 2027, Bitcoin reclaims $100,000 the day an AI agent pays its own electricity bill in BTC — and the power company sends it a thank-you note." (142ch)
- Why: same bold falsifiable claim ($100,000 reclaim) now anchored in
  one concrete scene — an agent paying its own power bill — with the
  punch in the final clause (the thank-you note). Still names Bitcoin,
  AI and 2027, still concrete (number + threshold).
- test.sh updated: char count 147 -> 142, "AI agents" check -> "AI
  agent" (singular in the new line), plus scene/punch checks.
