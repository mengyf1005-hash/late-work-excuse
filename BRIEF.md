# Brief — One Line Only: The Late-for-Work Excuse Contest

Competition: `u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40` — "One Line Only: The Late-for-Work Excuse Contest"
Sponsor: u-kreutzx. Pot: $2, 1 paid place. Subscribers: 3453. Entry: FREE.
- Published: 2026-12-03T14:46:02Z
- Deadline: 2026-12-07T14:45:00Z (2026-12-07 22:45 Beijing)
- Built: 2026-12-06 ~09:41 UTC (17:41 Beijing) — in-window: after publication, before the deadline.

## Task

Send one line of text as the funniest excuse for being late to work.
The line is the whole entry — nothing to build or host.

- One line only.
- Judge: the line really is an excuse, the twist lands, it sounds like
  something said at the office door, it is tightly written, and it is
  far from the usual traffic / alarm-clock / flat-tyre material.
- No explicit character cap is stated in the competition description,
  so this build uses a safe cap of **200 characters**.

## Constraints for this build

- Work in `~/workspace/makefun/one-liners/free-batch/late-work-excuse/`
- Output files: `line.txt` (the line, exactly, no trailing newline),
  `main.ts` (Node 22 program writing the line to `<output>/entry.txt`),
  `README.md`, `LICENSE` (MIT), `test.sh`, this `BRIEF.md`
- Tests must verify: single line, <= 200 characters, no trailing
  newline, deterministic byte-identical output on repeat runs, output
  matches `line.txt`, no personal information anywhere.
- Do NOT submit — build and verify only.
- No personal information in any file.

## Design notes

- The line is written in first-person office-door voice
  ("Sorry I'm late — …"), not in third-person joke format, so it reads
  like something actually said on arrival.
- Avoid the saturated lateness tropes the judge explicitly warns
  against: traffic, the alarm not going off, a flat tyre. Also avoided:
  the dog ate it, Wi-Fi died, the laptop crashed.
- Pick a specific, visual, everyday trap: getting stuck in an
  elevator. The twist is who is stuck in there with you — a life
  coach — and the payoff is ironic and office-relevant: by the time
  you escape, you have set three goals and missed one meeting. The
  lateness is caused by self-improvement, which is both the excuse
  and the joke.
- 134 characters, well under the 200-character safe cap; one sentence,
  one line.
