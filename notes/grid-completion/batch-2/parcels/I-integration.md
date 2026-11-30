# Parcel I: integration of batch 2

Brief for one agent, serial, after the other parcels; it may integrate in waves. Size: **large**.

Read: `CLAUDE.md` (Lean section, `Wip/`, generated files, Git); `content/README.md` ("Adding a space" step 5,
"Families", "Operators", "Open problems"); `notes/grid-completion/batch-2/research.md` (all) and every
parcel's hand-back; `notes/grid-completion/batch-1/parcels/I-integration.md` (what worked).

**Names (the rename that ran while batch 2 was planned):** the **closed extension** is book Example 12
(operator `closed-extension`, Lean `ClosedExtension`), the **open extension** book Example 16 (operator
`open-extension`, new in T1, Lean `OpenExtension`). Check that the rename has landed before you start.

## Steps

1. **Decisions first.** Confirm the owner's answers to D1 (cross-ids over the indiscrete member: deleted
   integer → `odd-even`, nested interval → `nested-interval` as a product) and D3 (the outcome of S12's work
   on M × P) before promoting the affected rows.
2. **Wave 1: theory and shared fixes.** Parcel R (already in `src/`), T1 (operator record, transfers), T2,
   T3: promote their staged records into `content/`; move their Lean out of `Wip/` (`git mv`) into
   `Operators/OpenExtension.lean`, `Operators/ProductTransfers.lean`, `Operators/OnePoint.lean`, the matching
   `Theorems/` files. **Shared content fixes** the rows need (research §2, §5): the `nonempty` condition
   (`lean: instance`) on `finite-discrete`, `arens-fort-space` and `baire-space`; `example_name` on the
   members used as construction arguments that lack one (`excluded-point-uncountable`, `right-order-reals`,
   `right-order-reverse-naturals`), worded like the existing ones; parcel X's cross-ids, sentences and results
   on `rationals`, `baire-space`, `discrete-naturals`; S2's deleted-integer cross-id and result on `odd-even`.
3. **Wave 2: base rows and families** (S4–S15's base rows, the two families), then **wave 3: constructed
   rows** (S1–S3, S8's and S10's one-point compactifications, S12's product), each with
   `uv run tools/new_space.py <id> --promote` (a construction only after its arguments). Move each Wip file to
   `Spaces/` (families' theory to `Theorems/` or `Spaces/` as batch 1 did), rename modules, add every file to
   `lean/TopologyByExample.lean` and `lean/README.md`, set each `lean.module`. Remove `Wip/` once empty (the
   scratch files must be gone).
4. **Open problem (if D3 stayed open):** add S12's problem record `problems/michael-line-product-countable-paracompactness.md`
   with the cell, and check that the row publishes with its explained open cell.
5. **Generated files.** `uv run tools/gen_content_check.py`; then `rm -rf lean/.lake/build && (cd lean && lake
   build)` with no errors and no warnings, and `(cd lean && lake lint)`. Batch 1's lesson: the generated
   statements break hand-tested code (universes, binders); each parcel ran the generator on a scratch copy,
   so problems here should be few: fix records, not the generator, unless it is wrong.
6. **Content.** `uv run python -m topology_by_example.content check`: 73 + 54 = 127 rows, every cell settled
   (one explained open cell if D3 stayed open). Space groups: add the new rows to `content/space-groups.yaml`
   (suggested groups: finite and Alexandrov spaces; topologies on ℕ and ℝ; extensions, sums and products;
   fans and sequential spaces; the long ray and its relatives; plane continua; classical counterexamples
   (Niemytzki, Michael, the deleted plank)).
7. **Differences.** Pin every flagged source difference in `data/crosswalks/content--sources/differences.yaml`
   with a note. Expected: book #62 second category (the double pointed reals are of second category: a
   product of ℝ with an indiscrete factor); book #119 weakly locally compact, locally relatively compact,
   σ-locally compact (the infinite broom is not locally compact at its vertex). Semiregular and extremally
   disconnected marks on non-Hausdorff rows should not flag (`book_bundles`); if one does, find out why before
   pinning.
8. **Prose pass.** Each new page's definition, description and results go through the project's pipeline
   (Sonnet writes, Opus checks the mathematics; a prose rewrite never touches front matter), grouped by
   parcel; then the prose lint (`content check`).
9. **Docs.** `CLAUDE.md` (grid size; the new families; the open extension operator; any rule D1 changed);
   `content/README.md` (D1's sentence if adopted; parcel R's change is already there);
   `notes/grid-completion/plan.md` §5.2 status line for batch 2.
10. **Tests and site.** `uv run pytest`; `uv run python -m topology_by_example.site build` and look at the new
    family pages, the grid and a few new space pages (the long ray, Niemytzki, a sine curve).
11. **Hand back** for the coordinator to commit (no commits by you): the units (Lean moves, theory promotion,
    shared fixes, rows by wave, generated files, pins, docs), rows added, cells by how obtained, flags and
    pins, the published/unpublished split of the site build, and anything that differs from research §1.2.

## Done when

All of the above pass.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
