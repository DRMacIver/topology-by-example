---
name: 'Half-space charts give compact neighbourhood bases'
kind: implication
hypotheses: [locally-euclidean-half-space]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LocalModels.Variable.locally_compact
cross_ids:
  pi-base: [T000332]
---
## Statement

Every space locally modelled on Euclidean half-spaces is locally compact.

## Proof

Given a neighbourhood of a point, intersect it with a chart domain at that
point. Its image is a neighbourhood in the model. A Euclidean half-space
is locally compact, so the image contains a compact neighbourhood of the
image point. Its inverse image under the chart is a compact neighbourhood
contained in the original one.
$\blacksquare$
