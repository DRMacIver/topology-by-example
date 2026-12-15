# Parcel T-P: theorems of `R2-P-k2h-compact-open`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `P` (`staging/theory/sat-P/`,
`lean/TopologyByExample/Wip/SatP*.lean`). Results file: `notes/sat-sampling/results/R2-P-k2h-compact-open.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.

- [0] In a KC space with a basis of compact open sets, a compact open neighbourhood of x missing y is closed, so x and y are separated.
  - forbidden: compact-open-basis, kc-space, not t2
- [1] A KC space in which every point has a neighbourhood base of compact sets is Hausdorff: a compact neighbourhood of x missing y is closed.
  - forbidden: kc-space, locally-compact, not t2

Two one-line results (KC + compact open basis ⇒ Hausdorff; KC + locally compact ⇒ Hausdorff), and the referee's extra claim at the end of the `.check.md` (k2-Hausdorff + compact open basis + X∖{p} Hausdorff for some p ⇒ Hausdorff) as a `kind: general` record if it is a parcel-sized proof.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
