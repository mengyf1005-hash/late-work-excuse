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

// Fail fast: the line is the whole entry, so validate it before any write.
if (LINE.length === 0) throw new Error("entry line must be non-empty");
if (LINE.includes("\n") || LINE.includes("\r")) throw new Error("entry line must be a single line");
if (LINE.length > 200) throw new Error(`entry line must be 200 characters or fewer (got ${LINE.length})`);
if (!LINE.endsWith(".")) throw new Error("entry line must end with a period");

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
