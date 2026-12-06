// Bold Bitcoin & AI 2027 — one-line entry writer.
//
// The entry line is stored here as a literal so the submission is
// self-contained, and this script writes it out to the file the
// make.fun grader reads, instead of only printing it to the console.

import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const submissionLine: string =
  "In 2027, Bitcoin reclaims $100,000 the day an AI agent pays its own electricity bill in BTC — and the power company sends it a thank-you note.";

// Where the grader expects the entry; overridable for local checks.
const outputDir: string = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";
const outputPath: string = join(outputDir, "entry.txt");

// A trailing newline keeps entry.txt byte-identical to line.txt.
const contents: string = submissionLine + "\n";

mkdirSync(outputDir, { recursive: true });
writeFileSync(outputPath, contents, "utf8");

const bytesWritten: number = Buffer.byteLength(contents, "utf8");
console.log(
  `entry written to ${outputPath} (${bytesWritten} bytes, ${submissionLine.length} chars)`,
);
