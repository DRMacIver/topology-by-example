---
name: 'Pseudonormality from countable compacta and the fixed-point property'
kind: implication
hypotheses: [collectionwise-hausdorff, countably-paracompact, compact-sets-countable, pointwise-countable-type, fixed-point-property]
conclusion: pseudonormal
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.pseudo_type_countable X t h1 h2 h3 h4
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h5)
---
## Statement

Suppose a [countably paracompact](../properties/countably-paracompact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
has [only countable compact subsets](../properties/compact-sets-countable.md)
and the [fixed-point property](../properties/fixed-point-property.md).
Then it is [pseudonormal](../properties/pseudonormal.md).

## Proof

The fixed-point property gives [closed specialisations](fixed-point-property-closed-specialization.md).
Since compact sets are countable, [their closures are compact](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Apply the [pseudonormality criterion](countably-paracompact-collectionwise-pointwise-type-pseudonormal-test.md). $\blacksquare$
