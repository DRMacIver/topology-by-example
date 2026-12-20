---
name: Core-compact collectionwise Hausdorff submetacompact T₀ spaces are locally relatively compact
kind: implication
hypotheses: [t0, submetacompact, collectionwise-hausdorff, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.ClosureCriteria.submeta_core
---
## Statement

Every [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submetacompact](../properties/submetacompact.md) [$T_0$](../properties/t0.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Apply core-compactness with the whole space as the open neighbourhood.
Each point has an open neighbourhood $V$ such that every open cover
of the space has a finite subfamily covering $V$. Such a set has
[compact closure](t0-submetacompact-cwh-weak-implies-locally-relatively-compact.md). $\blacksquare$
