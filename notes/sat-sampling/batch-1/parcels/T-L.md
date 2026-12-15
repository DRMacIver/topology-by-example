# Parcel T-L: theorems of `R2-L-weak-separation`

Follow `CONDITIONS.md` in this directory. Parcel name for paths: `L` (`staging/theory/sat-L/`,
`lean/TopologyByExample/Wip/SatL*.lean`). Results file: `notes/sat-sampling/results/R2-L-weak-separation.md` (and its
`.check.md`, which wins where they differ).

Formalise and stage, as theorem records, the results below (index = position in the results file's JSON
list; the combination is the forbidden one, so read it as an implication). Spaces and values on spaces are
other parcels' work.


This results file has no forbidden combinations in the ledger, but proves a general lemma worth a record: the one-point compactification of a Hausdorff space is k2-Hausdorff (a transfer theorem for the operator `one-point-compactification`: read `content/operators/one-point-compactification.md` and the existing `content/theorems/one-point-compactification-*.md` records and their Lean for the shape). Formalise that, and the KC and US values of the compactification if the file proves general versions.

This brief was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
