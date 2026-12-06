// AI Agent Excuse — make.fun one-liner entry.
//
// This program produces the competition artifact: it writes the single
// entry sentence to a file named entry.txt inside the output directory.
// The directory comes from MAKEFUN_OUTPUT_DIR and falls back to /output
// when that variable is unset, which is the grader's location.
//
// The sentence below is fixed in the source. Every run writes exactly
// the same bytes: no network access, no chance-based values, no
// clock reads, and nothing read from disk. The file is written without a trailing
// newline so the bytes match the entry line exactly.
import { mkdirSync, writeFileSync } from "node:fs";
import { join } from "node:path";

const ENTRY_LINE =
  "I deployed a self-healing architecture, and it healed itself by deleting the database, the backups, and my confidence in that order.";

const outputDir = process.env.MAKEFUN_OUTPUT_DIR ?? "/output";

mkdirSync(outputDir, { recursive: true });
writeFileSync(join(outputDir, "entry.txt"), ENTRY_LINE, { encoding: "utf8" });
