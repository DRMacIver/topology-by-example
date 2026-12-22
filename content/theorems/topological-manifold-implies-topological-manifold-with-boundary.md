---
name: 'Topological manifolds admit half-space charts'
kind: implication
hypotheses: [topological-manifold]
conclusion: topological-manifold-with-boundary
status: lean
lean: TopologyByExample.LocalModels.Manifold.withBoundary
cross_ids:
  pi-base: [T000777]
---
## Statement

Every topological manifold is a topological manifold with boundary.

## Proof

The space is Hausdorff and second countable. Its charts have a common
dimension, and [the conversion to half-space charts](locally-n-euclidean-implies-locally-n-euclidean-half-space.md)
preserves that dimension.
$\blacksquare$
