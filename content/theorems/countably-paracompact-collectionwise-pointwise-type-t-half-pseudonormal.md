---
name: 'Pseudonormality of countably paracompact collectionwise Hausdorff $T_{1/2}$ spaces of pointwise countable type'
kind: implication
hypotheses: [collectionwise-hausdorff, countably-paracompact, pointwise-countable-type, t-half]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_half
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_{1/2}$](../properties/t-half.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Each point [specialises to a closed point](t-half-closed-specialisations.md)
and [compact sets have compact closure](collectionwise-hausdorff-t-half-compact-closures.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
