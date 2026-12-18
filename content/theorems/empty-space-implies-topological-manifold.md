---
name: The empty space is a topological manifold
kind: implication
hypotheses: [empty-space-property]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.LocalModels.manifold_of_isEmpty
---
## Statement

Every [empty](../properties/empty-space-property.md) space is a [topological manifold](../properties/topological-manifold.md).

## Proof

The empty space is Hausdorff and second countable, and the local chart condition at every point holds vacuously for any fixed dimension (for instance dimension $0$). $\blacksquare$
