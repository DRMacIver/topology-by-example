---
name: 'Weakly locally compact collectionwise Hausdorff W-spaces with the fixed-point property are locally relatively compact'
kind: implication
hypotheses: [w-space, collectionwise-hausdorff, weakly-locally-compact, fixed-point-property]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.WSpace.relative_of_weak
lean_proof: >-
  @TopologyByExample.WSpace.relative_of_weak X t h1 h2
  (@TopologyByExample.CollectionwiseHausdorffSpace.closed_fixed_points X t h4) h3
---
## Statement

Let $X$ be a [weakly locally compact](../properties/weakly-locally-compact.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
[$W$-space](../properties/w-space.md).
If $X$ has the [fixed-point property](../properties/fixed-point-property.md),
then $X$ is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives a [closed specialisation of each point](fixed-point-property-closed-specialization.md).
Apply the [compact neighbourhood criterion](w-space-collectionwise-hausdorff-weak-local-test.md). $\blacksquare$
