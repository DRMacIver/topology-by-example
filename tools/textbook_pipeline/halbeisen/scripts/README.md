# Halbeisen build, check and page scripts

Infrastructure for formalizing Halbeisen, *Combinatorial Set Theory* (3rd ed.), into
`lean/Textbooks/Halbeisen.lean` + `lean/Textbooks/Halbeisen/**` (module prefix `Halbeisen`).
Everything here lives under the gitignored `work/halbeisen/`. The `hb_*` scripts in this directory
belong to the agent-workflow side and are documented separately. Setup log:
`work/halbeisen/notes/infra-notebook.md`.

All paths below are relative to the worktree root. Scripts can be called from any directory.

## The scratch Lake project: `work/halbeisen/build/`

- `lakefile.toml`: one library `Halbeisen` with `srcDir = "../../../lean/Textbooks"`, so it compiles
  the tracked sources in place. It requires only Mathlib, not `TopologyByExample`. It uses the same
  `leanOptions` as `lean/Textbooks/lakefile.toml`, so the Mathlib standard linter set is off, plus
  **`allowNonModules = true`** (see "Module system" below).
- `lean-toolchain`, `lake-manifest.json`: copies of `lean/`'s pin (Lean v4.37.0-rc1, Mathlib
  `d747d523…`). The manifest is `lean/lake-manifest.json` with the package renamed. Never run
  `lake update` here.
- `.lake/packages/`: an APFS copy-on-write clone (`cp -cR`) of the main checkout's prebuilt
  `lean/.lake/packages`. It is 7.6 GB logical and shares blocks, so it uses almost no real disk.
  Mathlib is never rebuilt: `lake build --no-build Mathlib` reports everything up to date.
- Our build outputs go to `.lake/build/`. Our own state files are `.lake/halbeisen-build.lock`,
  `.lake/halbeisen-env` (cached `lake env`) and `.lake/halbeisen-stamps/`. Deleting any of these
  is safe: they are recreated as needed.

Do not run `lake build` in `work/halbeisen/build` by hand while agents are checking files: go through
`check.sh` or `check_all.sh`, which take the build lock. Lake has no lock of its own, and it deletes
a module's `.olean` before rebuilding it.

## `check.sh [--allow-sorry] FILE.lean`

Compiles one file of the tree (`lean/Textbooks/Halbeisen.lean` or `lean/Textbooks/Halbeisen/**.lean`),
using the scratch project's options. It fails on any error **or warning**.

- `--allow-sorry` (statement stage): `declaration uses 'sorry'` warnings are tolerated and counted.
  Every other warning and every error still fails. Note that Lean's unused-variable linter is
  silent in a declaration whose body is `sorry`, so some warnings only appear once the proof is in.
- **Exit codes:** `0` clean; `1` the file has errors or non-allowed warnings; `2` usage error (no
  such file, or a file outside the tree); `3` an imported `Halbeisen.*` module does not build (its
  Lake errors are printed; the fault is upstream, so run `check.sh` on that file); `4` internal
  failure or a timeout on the build lock (1 hour).
- **Output:** Lean's diagnostics for the file, verbatim (`<abs path>:<line>:<col>: error|warning: …`,
  multi-line messages included), then exactly one last line:
  `CHECK OK <file> errors=0 warnings=W sorry=S`, `CHECK FAIL <file> errors=E warnings=W sorry=S`,
  or `CHECK IMPORT-FAIL <file>: …`.
- **Imports:** the file's `Halbeisen.*` imports are rebuilt first if they are not up to date, for
  example if another agent edited them. The file itself is only elaborated: no `.olean` is written
  for it, so a half-edited file never affects anyone else. A dependent file sees this file's new
  contents the next time it is checked, because its imports are then rebuilt.
- **Concurrency:** safe to run from many agents at once on different files. Import freshness is
  decided without Lake (`freshness.py`, using file times and stamps). Only when an import is stale
  does `lake build` run, under an exclusive `lockf` lock, rechecked after the lock is acquired.
  The script retries automatically when Lake reports that a source "changed since build began", and
  when elaboration hits an `.olean` that another process's rebuild has just removed.
- **Timings (measured on this machine, 12 cores):** about 2.8 s for a small file whose imports
  are up to date. Most of that is loading Mathlib, so large files add their own elaboration time.
  10 concurrent checks of small files took 13 s wall in all. 10 concurrent checks right after their
  shared import changed took 18 s wall: one rebuild, and the others waited for it. A stress run of
  10 workers × 5 checks, while the shared import was rewritten every 3 s, gave 50/50 correct results.

## `check_all.sh [--allow-sorry] [--base SHA]`

Runs every project-wide check. Every step runs even if an earlier one fails, except step 3, which
needs a successful build. The exit code is 0 only if everything passes.

1. **build:** `lake build Halbeisen --wfail`, holding the build lock. The output is also parsed for
   `warning:` lines. Without `--wfail` and with sorry warnings tolerated under `--allow-sorry`.
   Lake replays the stored warnings of up-to-date modules, so an old warning fails a later strict
   run (tested).
2. **audit:** `audit.py` (below), with `--allow-sorry` and `--base` passed through. `FREEZE_BASE=SHA`
   in the environment works like `--base SHA`.
3. **axioms:** `lake env lean AxiomAudit.lean`. Every non-internal declaration from a `Halbeisen*`
   module must depend only on `propext`, `Classical.choice`, `Quot.sound` (and `sorryAx` under
   `--allow-sorry`). An `axiom` declaration fails on its own, even if nothing uses it.

The last line is `ALL CHECKS PASSED` (exit 0) or `CHECKS FAILED: <steps>` (exit 1); exit 2 means a
usage error. The run takes about 8–13 s on the stub: about 4 s incremental or 9 s clean for the
build, then the audit and axiom pass, each loading Mathlib. Exit statuses are captured explicitly,
never through a pipe, unlike the Engelking script that once masked a failed build.

**Planted-failure tests (run 2026-12-05; all plants removed afterwards).** Each plant was imported
from the root:

| plant | caught by | result |
|---|---|---|
| type error | build | `CHECKS FAILED: build axioms` |
| `sorry` | build, audit (sorry count) | `CHECKS FAILED: build audit axioms`; passes with `--allow-sorry` |
| unused-variable warning | build | `CHECKS FAILED: build axioms`; also fails under `--allow-sorry` |
| `axiom` + theorem using it | audit (banned), axioms (`BAD[is-axiom]`, `BAD[Halbeisen.zzAx]`) | `CHECKS FAILED: audit axioms` |
| `native_decide` | audit (banned), axioms (`BAD[…native_decide.ax_1_1]`) | `CHECKS FAILED: audit axioms` |
| orphan file not imported from the root | audit (reachability) | `CHECKS FAILED: audit` |
| a docstring that mentions `native_decide` | audit (banned word) | `CHECKS FAILED: audit`; `check.sh` exit 1 |

The table was re-run after the final changes, in three ways: `check_all.sh --base HEAD`,
`check_all.sh --allow-sorry` and `check.sh`. Every plant failed everywhere, with two expected
exceptions: `--allow-sorry` passed the `sorry` plant, and `check.sh` passed the orphan, because
reachability is checked only by `check_all.sh`.

In the first round, `check.sh` was tested on the same plants: type error, sorry, warning and broken import gave exit
codes 1, 1, 1 and 3; `--allow-sorry` gave 0 on the sorry plant and 1 on sorry plus a warning.

## `audit.py [--allow-sorry] [--base SHA] [--root DIR]`

This is a textual audit of `lean/Textbooks/Halbeisen.lean` and `lean/Textbooks/Halbeisen/**`. It
exits 1 if any check fails. Each check prints `== <check>: <count>` followed by indented items, and
the last line is `AUDIT OK` or `AUDIT FAIL`.

- **banned constructs:** each hit is reported as ``<file>:<line>: banned word `<word>` (the scan
  includes comments and docstrings: remove the construct, or reword the comment so the word does
  not appear)``. `check.sh` runs the same scan on its file. The banned words are `axiom`, `native_decide`, `maxHeartbeats`, `sorryAx`, `unsafe`,
  `implemented_by`, `@[extern`/`extern`, `ofReduceBool`/`ofReduceNat`, `Lean.trustCompiler`,
  `run_cmd`/`run_elab`/`run_meta`, `elab`/`elab_rules`/`macro`/`macro_rules`/`syntax`/
  `declare_syntax_cat`/`initialize` at the start of a line, `addDecl`/`addAndCompile`,
  `debug.skipKernelTC`, `set_option debug.`, `#eval`. The scan runs on raw text, comments included,
  so a docstring that merely mentions `native_decide` fails: reword it.
- **sorry:** counts `sorry` tokens in code (comments masked) and, separately, every occurrence of the word in a
  comment or docstring, reported as `<file>:<line>: the word \`sorry\` in a comment/docstring …` (the word is banned
  everywhere: a proved file must not describe a placeholder proof). Both are fatal unless `--allow-sorry`.
- **reachability:** every `.lean` file in the tree must be imported, transitively, from
  `lean/Textbooks/Halbeisen.lean`. `lake build Halbeisen` compiles only what the root reaches, so
  an orphan would otherwise go unchecked.
- **case collisions:** no two paths may differ only in letter case (the file system is
  case-insensitive).
- **statement freeze** (`--base SHA`): reports every declaration that existed under
  `lean/Textbooks/Halbeisen*` at commit SHA but is now missing (`removed/renamed`) or has a
  different statement (`changed`, with old and new text). Names are namespace-qualified, and
  declarations are matched across the whole tree, so moving one to another file is fine. Ignored:
  whitespace, line breaks, binder renames `h` → `_h`, and all comments and docstrings (masked on both sides,
  nested block comments included, so docstring prose that starts a line with `theorem` is not a declaration;
  2026-12-05). Compared: theorems, lemmas and instances
  by signature up to `:=`/`where`; `def`/`abbrev`/`structure`/`class`/`inductive`/`opaque` by the
  whole block (body, fields, constructors) up to the next blank line or column-0 line. Anonymous
  instances are keyed by their type.
- **allow-list for logged statement changes** (`--allow FILE`, default
  `work/halbeisen/status/freeze-allow.tsv`, created with a comment header). Each line is
  `name<TAB>reason[<TAB>statement-now]`, and `#` lines are comments. A listed change or removal is
  printed under "logged changes accepted by the allow-list (not failures)" with its reason, and does
  not fail the audit. Names are qualified as the audit prints them; the `Halbeisen.` prefix may be
  omitted. The optional third column pins the accepted new statement, exactly as printed after
  `now:` (`-` for a removal). If the statement changes again, the entry no longer matches and the
  change fails, marked `NOT allowed: … pins a different statement`. Entries that match no change are
  listed as stale (informational). To fill the file,
  `python3 scripts/audit.py --base SHA --propose-allow` prints one ready-made line for every
  unlisted change (reason `TODO reason (see DECISIONS-LOG.md)`, statement pinned) and nothing else.
  Paste the lines and replace the reasons with pointers to the `DECISIONS-LOG.md` entries.
  Relation to `hb_freeze.py`: its `accept FILE` moves the git-free snapshot used by `hb_freeze.py
  diff`, while this file serves the git-based audit. After a logged change, do both (or let
  `hb_freeze.py accept` append the `--propose-allow` lines for that file, if the pipeline is
  extended to do so).
  Tested on a scratch git repo: a changed def body, a changed
  theorem, a deletion, a move between files, and an `h`→`_h` rename with reflow gave exactly the
  expected 2 changed and 1 removed. Allow-list tests: a pinned entry and an unpinned entry were
  accepted; an entry pinning a different statement failed; a stale entry was reported without
  failing.

## `hb_overlap.py [FILE…] [--min 9] [--wide]` (copyright overlap check, DECISIONS H7)

Compares every comment and docstring of the tree (or of the given files) with the transcriptions of the item's
pages (glossary files: the chapter's pages; `--wide`: always the whole chapter). Text is normalised (lower case,
LaTeX commands and markup dropped, Greek letters and their LaTeX names identified, punctuation removed). Every
maximal run of at least 9 consecutive words that also occurs consecutively in the book and contains at least 3
prose words (≥ 3 letters, not a Greek letter's name) is reported as `<file>:<line>: run of K words …`; the text
itself is never printed. Last line `OVERLAP OK (n files)` (exit 0) or `OVERLAP FAIL: …` (exit 1). About 0.3 s for
the chapter-4 tree.

## Pipeline helpers (2026-12-05 additions)

- **Compact work-lists.** `hb_worklist.py <stage> … [--compact] [-o FILE]`. `--compact` prints JSON with no spaces
  and the per-item objects as arrays; the workflow scripts expand either shape at their top, so the plain shape keeps
  working. `-o FILE` writes the JSON to FILE and prints one summary line (entry count, bytes, and for transcribe the
  mode counts). Shapes (only the repeated per-item key changes):
  - transcribe: `"p": [[page, "printed", "l"|"f"|"x"], …]` (light, full, forcing) instead of `"pages": [{page, printed, mode}]`;
  - segment: `"ck": [[k, first, last], …]` instead of `"chunks"`;
  - statements, related, proofs, finisher: `"it": [[id, pages, kind, proof_status, deferred_parts, labels, notes, converted], …]`
    instead of `"items"` (trailing absent fields omitted; `null` for an absent middle one; `labels`/`notes` only in
    finisher triage/retry/finish, `converted` only in rewire).
  - `transcribe --chapters 4-6` or `--chapters 4,7,9-10` lists several chapters at once (also `--chapter N`, `--pages`).
  Example: `python3 scripts/hb_worklist.py transcribe --chapters 4-6 --compact`; then pass the JSON as `args`.
- `hb_freeze.py accept FILE [FILE…]`: several files per call; a file that no longer exists is recorded as removed
  (nothing frozen in it).
- `hb_report.py errata`: section 1 lists every item whose current class is `*DEFERRED_ERRATUM` (with its current
  `class_reason`); section 2 (repaired) skips such items.
- `hb_log.py`: entries from per-item status files (`status/statements`, `status/proofs`) of items that are now
  deferred, or whose Lean file is gone, go to a "Superseded" section at the end of `pipeline/DECISIONS-LOG.md`.
- `hb_wire.py`: the generated umbrella disclosure is wrapped at 100 columns; the library root has no header.
- **Split glossaries** (DECISIONS F2, later 2026-12-05): `hb_worklist.py glossary --chapter N [--part-max 40]` adds
  `"parts": [{k, title, first, last, def_ids, pages, done}]` (kept as objects under `--compact`) when the chapter
  has more than 35 in-scope definition ids, and is unchanged otherwise. `hb_glossary.py plan --chapter N` lists the
  parts; `hb_glossary.py combine --chapter N [--check]` writes the combined `glossary/chNN.md`,
  `glossary/chNN.dropped.json` and `status/glossary/chNN.json` from the parts' files. `hb_wire.py` writes the
  umbrella `Glossary/ChNN.lean` that imports `Glossary/ChNN/PartK.lean`; `hb_freeze.py` snapshots files under
  `Glossary/ChNN/`; the statements work-list warns when a split glossary's combined files are missing or stale.

## `AxiomAudit.lean`

Run it with `cd work/halbeisen/build && lake env lean ../scripts/AxiomAudit.lean` after a build. It
prints one line per declaration, `proved|sorry|BAD[...] <kind> <module> <name>`, then
`TOTAL decls=N proved=N sorry=N bad=N`. Declarations are selected by **module** prefix `Halbeisen`,
whatever their namespace.

## Pages: `render_pages.sh [PDF] [DPI]` and `page_map.py`

- Output: `work/halbeisen/pages/pNNN.png` (150 dpi, 916×1388 px, about 265 KB each) and `pNNN.txt`
  (`pdftotext -layout` of that one page). NNN is the 1-based **PDF page index**, zero-padded, for
  all 619 pages; 163 MB in total; 20 s with 8 jobs. At 150 dpi the forcing relation ⊩ with its
  subscript ℙ, under-tildes on names, and sub- and superscripts are legible (checked on PDF page 370).
  The script is idempotent (existing files are skipped). The path of the book is the first argument or the
  environment variable `HB_PDF` (the owner's copy under `references/`).
- `work/halbeisen/pages/hires/pNNN.png`: the same pages at 300 dpi (1831×2775 px, 316 MB in all;
  49 s together with the rest). For decoration checks. `HIRES_DPI=0` skips them, and another value
  changes the resolution of newly rendered files (existing files are kept).
- **The printed page is not PDF index − 16.** The e-book omits blank versos, so the offset falls
  from 16 at the front to 3 at the back (14 for chapters 4–10, 11 around chapter 15, and so on).
  `pages/page-map.tsv` has the columns `pdf_index printed source`, where `source` is `head` (read
  from the running head; 572 pages), `inferred` (34 chapter-opening and part-title pages; part-title
  values may be off by one) or `unknown` (13 front-matter pages). `render_pages.sh` regenerates it
  through `page_map.py`.
- In `pNNN.txt` the forcing turnstile, and some decorations, are lost or mangled: always read the
  PNG for symbols.

## Module system

Mathlib at this pin is marked `requiresModuleSystem`. A file without a `module` header that imports
Mathlib gets the Lake warning `imports 'Mathlib' … designed for use with the module system; consider
adding 'module'`, and `--wfail` turns it into a failure. The scratch lakefile sets
`allowNonModules = true`, so both plain files and `module` files build cleanly here. (Plain `lean`,
and therefore `check.sh`, never emits this warning: it is a Lake check.) `lean/Textbooks/lakefile.toml`
does **not** set it, so plain files would warn if this tree were ever built by that package.

## Notes for calling agents

- Pass the file path, absolute or relative to the current directory. Read the last line for the
  verdict and the exit code for the category.
- Do not compile with bare `lean` or `lake env lean`: they skip the import rebuild and the
  warning policy.
- `check.sh` never writes an `.olean` for the file it checks. A file that only others import is
  compiled when a dependent is checked, or by `check_all.sh`.
- A file that `check.sh` passes can still fail `check_all.sh` if it is an orphan (not imported from
  the root) or uses a banned construct: `check.sh` does not run the audits.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
