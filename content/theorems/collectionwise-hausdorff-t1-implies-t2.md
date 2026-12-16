---
name: Collectionwise Hausdorff $T_1$ spaces are Hausdorff
kind: implication
hypotheses: [collectionwise-hausdorff, t1]
conclusion: t2
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.t2Space
cross_ids:
  pi-base: [T000919]
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_1$](../properties/t1.md) space is [Hausdorff](../properties/t2.md).

## Proof

Any two distinct points form a closed discrete set by $T_1$. Collectionwise
Hausdorffness therefore gives them disjoint open neighbourhoods. $\blacksquare$
