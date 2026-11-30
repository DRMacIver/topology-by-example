# Parcel I: integration of batch 3

Brief for one agent, serial, after the other parcels; it may integrate in waves as parcels hand back. Size:
**large**.

Read: `CLAUDE.md` (Lean section, `Wip/`, generated files, Git); `content/README.md` ("Adding a space" step 5,
"Families", "Operators", "Open problems", "Theorems": `forward_lean`); `notes/grid-completion/batch-3/research.md`
(all) and every parcel's hand-back; `notes/grid-completion/batch-2/parcels/I-integration.md` (what worked).

## Steps

1. **Decisions first.** Confirm the owner's answers to research §5 D1 (page boundaries: the closed-ray family; the
   "same row" pairs on separate pages; the integer broom and S186 as base rows) and D2 (the rational and irrational
   extensions as four pages or two families), and S8's finding on whether the radial metric plane and the wheel
   without its hub are homeomorphic (if they are: one page, two cross-ids).
2. **Wave 1: theory.** Promote T1's and T2's staged records into `content/` (properties, theorems); move their Lean
   out of `Wip/` (`git mv`) to `Theorems/` (T1: e.g. `Theorems/Submetrizable.lean`, `Theorems/Jones.lean` or into the
   existing file of the Jones lemmas, `Theorems/Dowker.lean`, `Theorems/LinearOrderSequentiallyCompact.lean`,
   `Theorems/CompletelyMetrizableUnion.lean`) and `Operators/ProductTransfers.lean` (T2). Replace
   `content/theorems/open-extension-second-category.md` by T1's staged copy with `forward_lean`. Then, with
   `remaining <id>` for every existing space: where a directly asserted value is now derived (the Niemytzki plane's
   ¬normal and ¬countably paracompact through the new fact; any sequential compactness T1 lists), replace it by the
   fact or remove it ("assert the minimal set"), and say which in the hand-back. Run `content check` (the slice
   guards must pass with Dowker's theorem and the new implications).
3. **Wave 2: base rows and the family** (S1–S16 except the two constructed rows), each with `uv run
   tools/new_space.py <id> --promote` (the family `closed-ray-topologies` with its first member). Move each Wip file to
   `Spaces/` (the family's theory to `Theorems/ClosedRayTopologies.lean`; the general theorems the space parcels own
   to `Theorems/`: the deleted-product lemma, the refinement-connectedness lemma, the twins lemma, the quotient lemmas,
   the Knaster–Kuratowski lemma), rename modules, add every file to `lean/TopologyByExample.lean` and
   `lean/README.md`, set each `lean.module`. Then **wave 3: constructed rows** (`dieudonne-plank`, `long-circle`).
   Remove `Wip/` once empty (scratch files must be gone). If a staged row has no `nonempty` condition recorded, add it
   (`lean: instance` or a witness), so that later batches can build on it.
4. **Open problem (if S5 could not settle it):** promote S5's draft `problems/radial-plane-second-category.md` with
   the cell, and check that the row publishes with its explained open cell.
5. **Generated files.** `uv run tools/gen_content_check.py`; then `rm -rf lean/.lake/build && (cd lean && lake
   build)` with no errors and no warnings, and `(cd lean && lake lint)`. Each parcel ran the generator on a scratch
   copy, so problems should be few: fix records, not the generator, unless it is wrong.
6. **Content.** `uv run python -m topology_by_example.content check`: 126 + 59 = **185 rows**, every cell settled (one
   explained open cell if the radial plane's stayed open). **Space groups** (`content/space-groups.yaml`): suggested
   additions — planks (with the Tychonoff and deleted Tychonoff planks); refinements of ℝ and the plane (the extensions,
   the countable complement extension, the deleted sequence of intervals, the plane topologies of S5 and S6, beside the
   K-topology and the Niemytzki plane); doubled points (with the lines with origins and the circle with two origins);
   countable non-regular spaces (Arens squares, minimal Hausdorff, Golomb, Kirch, irrational slope, beside the
   non-Urysohn space); hedgehogs and wedges (with the metric fan); continua (with the sine curves and brooms; the
   Knaster–Kuratowski fans); ordered spaces (the closed-ray family beside the right-order family; ω₁ + 1 + ω*; the long
   circle and altered long ray with the long rays); ultrafilter spaces (with βℕ and the single ultrafilter); small
   non-Hausdorff spaces.
7. **Differences.** Pin every flagged source difference in `data/crosswalks/content--sources/differences.yaml` with a
   note. Expected (10): book #80 Urysohn (the Arens square is not Urysohn); book #115 weakly locally compact, locally
   relatively compact, σ-locally compact (the nested rectangles are closed in the plane, hence locally compact; the book
   says not); book #122 and #123, the same three columns each (the nested angles and the infinite cage are not locally
   compact at their apex points; the book says they are). All are already pinned book–π-Base disagreements. Semiregular
   and extremally disconnected marks on non-Hausdorff rows should not flag (`book_bundles`); if one does, find out why
   before pinning. Anything else that flags: read the parcel's argument before pinning.
8. **Prose pass and content checks.** Each new page's definition, description and results go through the project's
   pipeline (Sonnet writes, Opus checks the mathematics; a prose rewrite never touches front matter), in about five
   groups (planks and ultrafilter spaces; extensions and plane topologies; doubled points, orders and small spaces;
   Arens squares and countable connected spaces; hedgehogs, continua, manifolds). **The checkers look hardest at
   descriptions**: every sentence must be a value of the page, a result on the page, a result on a linked page, or a
   classical homeomorphism with a verified reference; no non-homeomorphism claim without a result (nine rows of this
   batch share their row with an existing space). Then the prose lint (`content check`).
9. **Docs.** `CLAUDE.md` (grid size: 185 rows × 44; families: 12; the new secondary properties need no mention unless
   the text lists them); `notes/grid-completion/plan.md` §5.2 status line for batch 3.
10. **Tests and site.** `uv run pytest`; `uv run python -m topology_by_example.site build` and look at the new family
    page, the grid and a few new pages (the Knaster–Kuratowski fan, the Arens square, the long circle, the radial plane).
11. **Hand back** for the coordinator to commit (no commits by you): the units (theory promotion and the minimal-set
    edits of existing rows, Lean moves, rows by wave, generated files, pins, docs), rows added, cells by how obtained,
    flags and pins, the published/unpublished split of the site build, and anything that differs from research §1.2.

## Done when

All of the above pass.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
