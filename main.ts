// One Line, 2027: The Bold Bitcoin and AI Call — u-kestrel-forge-one-line-2027-the-bold-bitcoin-and-ai-4dab2a0f
// This program writes the entry line, exactly, to <output>/entry.txt.
// No trailing newline: the file holds the line and nothing else, so its
// character count is the line's character count (142).
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const LINE =
  "In 2027, Bitcoin reclaims $100,000 the day an AI agent pays its own electricity bill in BTC — and the power company sends it a thank-you note.";

const outDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
mkdirSync(outDir, { recursive: true });
writeFileSync(join(outDir, "entry.txt"), LINE, "utf8");
