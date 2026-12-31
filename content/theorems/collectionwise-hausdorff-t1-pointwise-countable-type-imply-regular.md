---
name: 'Collectionwise Hausdorff T₁ spaces of pointwise countable type are regular'
kind: implication
hypotheses: [collectionwise-hausdorff, t1, pointwise-countable-type]
conclusion: regular
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.regular_of_type
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$T_1$](../properties/t1.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md) is
[regular](../properties/regular.md).

## Proof

The space is [Hausdorff](collectionwise-hausdorff-t1-implies-t2.md),
so compact sets are closed. Each point is its own closed specialisation.
Apply the [neighbourhood shrinking theorem](collectionwise-hausdorff-pointwise-type-shrinking.md)
to any point and any closed set missing it. $\blacksquare$
