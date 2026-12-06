// One Line Only: The Late-for-Work Excuse Contest — u-kreutzx-one-line-only-the-late-for-work-excuse-83242b40
//
// One line, 200 characters or fewer (safe cap; no explicit cap stated):
// the funniest excuse for being late to work. This program writes that
// line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else.
// Character count is 134 (136 bytes in UTF-8: the em dash is 3 bytes).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "Sorry I'm late — I got stuck in the elevator with a life coach, and by the time I escaped, I'd set three goals and missed one meeting.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
