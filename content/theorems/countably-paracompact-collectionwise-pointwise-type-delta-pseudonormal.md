---
name: 'Pseudonormality of Δ-spaces of pointwise countable type under two covering conditions'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, t0, pointwise-countable-type, delta-set-space]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_delta
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_0$](../properties/t0.md)
[$\Delta$-space](../properties/delta-set-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every countably compact subspace is a $\Delta$-space and thus
[compact](countably-compact-delta-set-space-imply-compact.md).
Apply the [closed subspace criterion](countably-paracompact-collectionwise-pointwise-type-closed-countably-compact.md). $\blacksquare$
