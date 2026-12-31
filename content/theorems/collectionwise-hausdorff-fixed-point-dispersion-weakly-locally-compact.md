---
name: 'Closed compact neighbourhoods in collectionwise Hausdorff spaces with the fixed-point property and a countable dispersion set'
kind: implication
hypotheses: [collectionwise-hausdorff, has-countable-dispersion-set, weakly-locally-compact, fixed-point-property]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion
lean_proof: >-
  @TopologyByExample.CollectionwiseHausdorffSpace.local_dispersion X t h1 h2 h3
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4)
---
## Statement

Every [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space with the [fixed-point property](../properties/fixed-point-property.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives
[closed specialisations](fixed-point-property-closed-specialization.md).
Thus [compact sets have compact closure](collectionwise-hausdorff-countable-exceptions-compact-closures.md).
Take interiors of compact neighbourhoods. $\blacksquare$
