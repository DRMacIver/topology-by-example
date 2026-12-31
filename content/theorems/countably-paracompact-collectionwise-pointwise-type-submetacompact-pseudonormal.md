---
name: 'Pseudonormality from pointwise countable type and submetacompactness'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, t0, submetacompact, pointwise-countable-type]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_submeta
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[submetacompact](../properties/submetacompact.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Each point [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
and [compact sets have compact closure](t0-submetacompact-cwh-weak-implies-locally-relatively-compact.md).
The [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md)
therefore applies. $\blacksquare$
