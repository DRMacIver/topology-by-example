---
name: 'Paracompactness of Lindelöf collectionwise Hausdorff spaces of pointwise countable type with the fixed-point property'
kind: implication
hypotheses: [collectionwise-hausdorff, lindelof, fixed-point-property, pointwise-countable-type]
conclusion: paracompact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.paracompact_type_fixed
---
## Statement

Every [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[Lindelöf](../properties/lindelof.md) space of
[pointwise countable type](../properties/pointwise-countable-type.md)
with the [fixed-point property](../properties/fixed-point-property.md)
is [paracompact](../properties/paracompact.md).

## Proof

The fixed-point property gives a
[closed specialisation of each point](fixed-point-property-closed-specialization.md).
Apply the [paracompactness criterion](collectionwise-hausdorff-lindelof-pointwise-type-paracompact.md). $\blacksquare$
