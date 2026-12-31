---
name: 'Core-compact collectionwise Hausdorff W-spaces with the fixed-point property are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, core-compact, fixed-point-property]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_core
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_core X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4) h3
---
## Statement

Let $X$ be a [core-compact](../properties/core-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives a [closed specialisation of each point](fixed-point-property-closed-specialization.md).
Apply the [core-compactness criterion](w-space-collectionwise-hausdorff-core-test.md). $\blacksquare$
