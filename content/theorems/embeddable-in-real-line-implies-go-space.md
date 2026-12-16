---
name: 'Subspaces of the real line are GO-spaces'
kind: implication
hypotheses: [embeddable-in-real-line]
conclusion: go-space
status: lean
lean: TopologyByExample.GeneralizedOrderedSpace.of_real_embedding
cross_ids:
  pi-base: [T000120]
---
## Statement

Every space embeddable in the real line is a GO-space.

## Proof

Use the order inherited from the real line. The space is Hausdorff,
and traces of open intervals form a base of convex sets.
$\blacksquare$
