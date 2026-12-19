---
name: Core-compact collectionwise Hausdorff D-spaces are locally relatively compact
kind: implication
hypotheses: [van-douwen-d-space, collectionwise-hausdorff, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.dSpace_core
---
## Statement

Every [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Apply core-compactness with the whole space as the open neighbourhood.
Each point has an open neighbourhood $V$ such that every open cover
of the space has a finite subfamily covering $V$. Such a set has
[compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md). $\blacksquare$
