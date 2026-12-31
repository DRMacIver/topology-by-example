---
name: 'Pseudonormality from pointwise countable type and σ-discreteness'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, t0, sigma-discrete, pointwise-countable-type]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_sigma
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[σ-discrete](../properties/sigma-discrete.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Every countably compact subspace is σ-discrete and thus
[compact](countably-compact-sigma-discrete-imply-compact.md).
The [closed subspace criterion](countably-paracompact-collectionwise-pointwise-type-closed-countably-compact.md)
applies. $\blacksquare$
