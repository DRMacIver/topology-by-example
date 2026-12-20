# Marked railway tree witnesses: integration notes

Recorded 18 December 2026, when the eight marked railway tree spaces (`marker-tree-{rsw,nat,sum,cut}-{rigid,double}`)
and their Lean modules (`Theorems/Marker*`, `Theorems/NormInfinityExtension`, `Theorems/PolishBaseEmbedding`,
`Theorems/ZeroDimensionalUnions`, `Spaces/Marker{RSW,Nat,Sum,Cut}`) were integrated. They give unconditional
witnesses for the eight rows `100001111100`, `100000001100`, `111111111100`, `111110001100`, `100111111100`,
`100110001100`, `101111111100` and `101110001100` of this study.

## Deviations from the reviewed mathematics

- **Base of the dimension-one pair.** The reviewed construction for the stratum with all four dimension properties
  true uses a one-point base. The formalisation needs an infinite base (the root attachments are an injective
  sequence dense in the base), so it uses the countable discrete space ℕ instead. The spaces are therefore named
  `marker-tree-nat-*` (Lean namespace `MarkerNat`). The proved rows are the claimed ones.
- **Dimension at most one.** Over a discrete base every point of the root piece is an attachment point, so the
  railway tree is the union of two zero-dimensional sets (the weight argument of `Theorems/MarkerDim`), and adding
  the point at infinity keeps dimension at most one.
- **Finite dimension over the two-coordinate section.** Instead of a countable closed sum theorem, the
  formalisation propagates a finite cover by zero-dimensional sets from the base to the tree, its double and their
  points at infinity (`Theorems/MarkerSpaceFin`), and applies the library's finite-cover criterion.

## Tooling

- `tools/select_study_witnesses.py --reselect-witnesses` only adds alternatives to patterns that already have a
  witness, and `tools/study_update.py` does not apply a study's ambient properties (with this spec it proposes
  714 candidates instead of 125, including spaces that are not completely metrizable). The eight rows were
  therefore added to `content/certificates/biconnected-polish-spaces/witnesses.json` with the library functions
  `sparse_studies.check_witness` and `write_witnesses_config`, which do apply the ambient.
  `study_replay biconnected-polish-spaces` then reports 125 candidates, 9 unconditional.
- This spec had no `id:`, which `study_update.py` requires; it was added at integration.

---

This note was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of Deklan Webster.
