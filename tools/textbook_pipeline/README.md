# Textbook formalization pipeline (archived)

This directory holds the pipeline that produced the Tier-2 import `lean/Textbooks/Halbeisen/`
(Halbeisen, *Combinatorial Set Theory*, 3rd edition), archived as it was run in December 2026. It is
Claude Code Workflow scripts (`halbeisen/pipeline/workflows/*.js`) that drive Haiku-class agents, with
Opus-class agents as review gates and for the hardest proofs, together with deterministic check scripts
(`halbeisen/scripts/`) and the governing documents (`halbeisen/pipeline/`: `DECISIONS.md`, `RUNBOOK.md`,
`TRANSCRIPTION.md`, `ch03-levels.md`; `halbeisen/scripts/README.md` describes each script).

## Stages

Read `halbeisen/pipeline/RUNBOOK.md` for the full procedure. In one line each:

1. Render the pages of the book to images and text (`render_pages.sh`, `page_map.py`).
2. Transcribe every page to Markdown with LaTeX, proofread, and check decorations (`transcribe.js`).
3. Segment each chapter into numbered items and classify them as in scope or not (`segment.js`).
4. Write glossaries: the definitions and notation each chapter uses (`glossary.js`).
5. Formalize the statements of the in-scope items: translation, a blind back-translation, comparison with
   the page, and Opus review (`statements.js`); then freeze them (`hb_freeze.py`), so that every later
   change to a statement is logged.
6. Prove them, with review and a finishing pass for the hard cases (`proofs.js`, `finisher.js`).
7. Check mechanically: strict build, axiom audit, the statement-freeze audit, and the checks for
   duplicated declarations and for docstrings too close to the book's wording (`check.sh`,
   `check_all.sh`, `audit.py`, `AxiomAudit.lean`, `hb_freeze.py`, `hb_dedupe.py`, `hb_overlap.py`).
8. Consolidate the per-item library into per-chapter modules (`tools/consolidate_textbook.py`), accepted by a
   strict build, an identical declaration dump and an axiom audit (`checks/`). This stage was added after the
   Halbeisen run, and it was applied to both tracked libraries; see `docs/textbook-imports.md`.

## What is not here

Page images, transcriptions, per-item status files, glossary drafts and the detailed reports stay in the
untracked working area (`work/`), because they derive from the owner's copy of the book. The scripts
therefore cannot be run end to end from a clean checkout; the book is supplied as a path argument or the
environment variable `HB_PDF`.

## Layout and reuse

The documents refer to paths such as `work/halbeisen/...`: that is how the pipeline was laid out when it
ran. The scripts locate everything relative to their own directory and expect to live at
`work/<book>/scripts`, with `work/<book>/pipeline` beside them and a scratch Lake project at
`work/<book>/build`; to reuse the pipeline, copy the two directories there. The book-specific parts are the
`hb_` file naming, the chapter tables in `hb_common.py`, the Lean namespace `Halbeisen`, and
`DECISIONS.md`.

The tracked tree `lean/Textbooks/Halbeisen/` is the consolidated one, so the per-item scripts in
`halbeisen/scripts/` (the per-file checks, the statement-freeze audit, the duplicate and overlap checks) apply
to the per-item working layout only, not to the tracked modules.

## Lessons

- Check every definition that theorems assume for being false or trivial in a degenerate case.
- Statements that are never proved (cited results, related results) need an independent review, because no prover will catch a slip in them.
- Freeze statements before proving and log every later change to one.
- Consolidate before deleting the per-item build output: the consolidation tool reads its `.ilean` files, and the
  "before" declaration dump must be taken from it.
- A prover's Lean-checked counterexample is an erratum to triage against the page, not a failed proof.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
