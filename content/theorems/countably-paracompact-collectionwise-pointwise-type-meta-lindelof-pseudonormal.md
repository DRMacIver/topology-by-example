---
name: 'Pseudonormality from pointwise countable type and the meta-Lindelöf property'
kind: implication
hypotheses: [countably-paracompact, collectionwise-hausdorff, t0, meta-lindelof, pointwise-countable-type]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_meta
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[meta-Lindelöf](../properties/meta-lindelof.md)
[$T_0$](../properties/t0.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
is [pseudonormal](../properties/pseudonormal.md).

## Proof

Countable paracompactness gives countable metacompactness.
Thus every point [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
and [compact sets have compact closure](t0-meta-lindelof-countably-metacompact-cwh-weak-implies-locally-relatively-compact.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
