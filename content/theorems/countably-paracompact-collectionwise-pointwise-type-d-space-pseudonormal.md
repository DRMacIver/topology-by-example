---
name: 'Pseudonormality of countably paracompact collectionwise Hausdorff D-spaces of pointwise countable type'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, pointwise-countable-type, van-douwen-d-space]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_dSpace
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
of [pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Each point [specialises to a closed point](paracompact-collectionwise-hausdorff-van-douwen-d-space-implies-normal.md)
and [compact sets have compact closure](van-douwen-d-space-cwh-weak-implies-locally-relatively-compact.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
