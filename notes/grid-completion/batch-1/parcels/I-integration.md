# Parcel I: integration of batch 1

Brief for one agent, serial, after the other parcels (it may integrate in waves: the theory parcels and the
base rows first, so that the constructed rows' arguments are in `content/`). Size: **medium–large**.

Read: `CLAUDE.md` (Lean section, `Wip/`, generated files, Git); `content/README.md` ("Adding a space" step
5, "Families"); `notes/grid-completion/batch-1/research.md` (all) and every parcel's hand-back.

## Steps

1. **Order.** Wave 1: parcels R, T1, T2 (their records are already in `content/`; their Lean is in `Wip/`),
   and the rows that are arguments of constructions: `real-line`, `half-open-interval`, `circle`,
   `finite-discrete`, `cocountable-reals`, `fort-countable`, `omega-one-plus-one`. Wave 2: everything else.
2. **Lean.** Move each Wip file with `git mv` to its place: theory to `Theorems/` (T1 →
   `Theorems/SmallClasses.lean` or merged into the existing topic files; invariance lemmas into
   `Theorems/HomeomorphInvariance.lean`), T2 into `Operators/Product.lean`, `ClosedExtension` to
   `Operators/ClosedExtension.lean`, `CocountableTopology` to `Theorems/CocountableTopology.lean`, the
   `OnePoint W ≃ₜ WithTop W` lemma to `Theorems/`, each space or family file to `Spaces/` (or `Theorems/` for
   a family's theory, as `CofiniteTopology.lean` is). Rename modules, fix imports, add every file to
   `lean/TopologyByExample.lean` and `lean/README.md`, set each space's `lean.module` and each family's
   `lean.module`. Remove `Wip/` once empty. Resolve any lemma proved twice by keeping the owner's (research
   §6 lists owners).
3. **Promote.** `uv run tools/new_space.py <id> --promote` for every staged space and family, in wave order
   (a construction only after its arguments).
4. **Generated files.** `uv run tools/gen_content_check.py`; `uv run tools/gen_mathlib_crosswalk_check.py` if
   T1 added a Mathlib cross-id; then `rm -rf lean/.lake/build && (cd lean && lake build)` with no errors and
   no warnings, then `(cd lean && lake lint)`. Watch the universe of the ordinal family (`Set.Iio α` in
   `Type 1`) in the generated family check.
5. **Content.** `uv run python -m topology_by_example.content check`. Grid: 35 new rows, every cell settled
   (research §1.2 expects no open cell). `conditions.yaml`: add the implied-by literals T1 listed for its
   secondary properties, with their Lean proof terms.
6. **Differences.** Pin every flagged source difference in `data/crosswalks/content--sources/differences.yaml`
   with a note. Expected: book #24 (uncountable Fort space) countable chain condition (the book says yes;
   it has uncountably many isolated points). The book's semiregular and extremally disconnected marks on
   non-Hausdorff spaces should not flag (`book_bundles`); if any does, find out why before pinning.
7. **Prose pass.** Each new page's definition, description and results go through the project's pipeline
   (CLAUDE.md "Reader-facing prose": a Sonnet pass writes, Opus checks the mathematics; a prose rewrite never
   touches front matter). Group by parcel; run the prose lint (`content check`) after.
8. **Docs.** `CLAUDE.md` (grid size: 39 + 35 = 74 rows by 44 main properties, the new families, the new
   secondary properties); `content/README.md` only if a parcel changed a rule (parcel R's check);
   `notes/grid-completion/plan.md` §5.1 status line.
9. **Tests and site.** `uv run pytest`; `uv run python -m topology_by_example.site build` and look at the new
   family pages (the right order family has six columns) and the grid.
10. **Commit** in coherent units (Lean moves, content promotion, generated files, pins, docs) to `main`, with
    the session's trailer; do not push.

## Done when

All of the above pass; report rows added, cells by status (Lean-verified, derived, from transfers), flags
and pins, the published/unpublished split of the site build, and anything that differs from research §1.2.
