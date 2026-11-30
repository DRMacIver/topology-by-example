# Parcel I: integration of the property phase

Brief for one agent, serial, after every other parcel. Size: **medium**.

Read: `CLAUDE.md` (Lean section, `Wip/`, generated files, commits), research §5.4 and §6, and the hand-back
notes of every parcel.

## Steps

1. **Lean.** Move each Wip file with `git mv` to its final place (named in its parcel: `Theorems/GridProperties.lean`,
   `Theorems/Disconnectedness.lean`, `Theorems/ConnectednessExtremes.lean`, `Theorems/Category.lean`,
   `Theorems/CompactnessVariants.lean`, the separation file, `Theorems/Paracompactness.lean`); move the
   invariance lemmas into `Theorems/HomeomorphInvariance.lean`; move each cell section into its space's
   file under `Spaces/`; transfers into `Operators/*.lean` beside the existing ones. Rename modules, fix
   imports, add the new files to `lean/TopologyByExample.lean` and `lean/README.md`, remove `Wip/`.
   Resolve any lemma proved twice (keep the owner's, per the parcels' ownership lists).
2. **Content.** Check that every `lean:` name in parcel W's records exists; fill gaps.
3. **Generated files.** `uv run tools/gen_content_check.py`, `uv run tools/gen_mathlib_crosswalk_check.py`
   (if the Mathlib crosswalk gained `LocallyCompactSpace`/`BaireSpace` entries), then
   `rm -rf lean/.lake/build && (cd lean && lake build)` with no errors and no warnings, then `lake lint`.
4. **Checks.** `uv run python -m topology_by_example.content check`; the grid has no unknown cell (expect
   2 independent cells on the initial part, nothing else); every flag either disappears through parcel R's
   rules or is pinned in `data/crosswalks/content--sources/differences.yaml` with a note (research §5.4
   expects none after parcel R; without it, 5 bundling cells and 12 dashes). Slices: every existing
   study's check still passes (the new properties are not in any study; check the theory guard, which
   projects all implications onto each study: the new chains through new properties must not forbid a row
   a study allows; if one does, that is a missing basis theorem to report, not to hide).
5. **Docs.** `CLAUDE.md` (the grid is now 39 spaces × 44 main properties; the new secondary properties;
   the property-phase notes), `content/README.md` (parcel R's rules), `lean/README.md`.
6. `uv run pytest`; site build `uv run python -m topology_by_example.site build` (property pages, the
   properties diagram now has many more implications: look at it).
7. Commit in coherent units (Lean, content, docs) to `main`, with the session's trailer; do not push.

## Done when

All of the above pass; report counts (main properties, cells by status, flags, pins) and anything that
differs from research §5.
