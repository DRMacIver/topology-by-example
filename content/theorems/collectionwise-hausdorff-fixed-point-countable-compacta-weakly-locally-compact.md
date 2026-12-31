---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff spaces with the fixed-point property and countable compact subsets'
kind: implication
hypotheses: [collectionwise-hausdorff, weakly-locally-compact, compact-sets-countable, fixed-point-property]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_countable
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.local_countable X t h1 h2 h3
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4)
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with the [fixed-point property](../properties/fixed-point-property.md)
and [only countable compact subsets](../properties/compact-sets-countable.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives
[closed specialisations](fixed-point-property-closed-specialization.md).
Since compact sets are countable,
[their closures are compact](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Take interiors of compact neighbourhoods. $\blacksquare$
