---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff $T_{1/2}$ spaces'
kind: implication
hypotheses: [collectionwise-hausdorff, weakly-locally-compact, t-half]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_half
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[weakly locally compact](../properties/weakly-locally-compact.md)
[$T_{1/2}$](../properties/t-half.md) space is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

At each point take a compact neighbourhood $K$.
Its [closure is compact](collectionwise-hausdorff-t-half-compact-closures.md),
so the closure of its interior is compact as well. $\blacksquare$
