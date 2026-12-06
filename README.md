# One Line Only: The Late-for-Work Excuse Contest

[![make.fun · u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40](https://make.fun/badge/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40)
[![rank](https://make.fun/badge/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40/mengyf1005-hash/late-work-excuse/rank.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40/leaderboard?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40)
[![reward](https://make.fun/badge/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40/mengyf1005-hash/late-work-excuse/reward.svg)](https://make.fun/bounty/u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40?utm_source=github&utm_medium=readme&utm_campaign=u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40)


Entry for make.fun competition `u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40`.

## The line

> Sorry I'm late — I got stuck in the elevator with a life coach, and by the time I escaped, I'd set three goals and missed one meeting.

134 characters — under the 200-character safe cap (no explicit cap is
stated in the competition description). One sentence, one line, nothing
else.

## Why this excuse

It is written the way a real person would actually say it at the office
door: first-person, apologetic, and self-incriminating rather than
polished-joke format. The lateness has a specific, visual cause —
getting stuck in an elevator — and the twist is who is stuck in there
too: a life coach. The payoff lands in the final clause and is ironic
and office-relevant: by the time you escape, you have set three goals
and missed one meeting. Self-improvement is both the excuse and the
joke, which is exactly what the judge rewards: a real excuse, a twist
that lands, and a line that sounds spoken, not written.

It avoids the stock lateness tropes the judge warns against — traffic,
the alarm clock, a flat tyre — as well as the dog ate it, Wi-Fi died,
and the laptop crashed.

## Competition

- Pot: $2, 1 paid place, 3453 subscribers, FREE entry.
- Published: 2026-12-03T14:46:02Z
- Deadline: 2026-12-07T14:45:00Z (2026-12-07 22:45 Beijing)
- Built in-window on 2026-12-06. Not submitted — build and verify only.

## How it works

`main.ts` (Node 22, TypeScript run as-is) writes the line, exactly and
with no trailing newline, to `<output>/entry.txt` — `/output` by default,
or `$MAKEFUN_OUTPUT_DIR` when the harness sets it. `line.txt` holds the
same line, byte for byte. Running it twice produces byte-identical
output: the line is a constant, there is no network, no randomness, and
no input.

## Run

```sh
MAKEFUN_OUTPUT_DIR=/tmp/out node main.ts
cat /tmp/out/entry.txt
```

## Tests

```sh
./test.sh
```

Checks: single line, no trailing newline, 134 characters (<= 200),
136 bytes (the em dash is 3 bytes in UTF-8), one sentence, ends with a
period, deterministic output across two runs (byte-identical), output
matches `line.txt`, no personal information in any file.

## License

MIT — see `LICENSE`.
