---
name: 'Compact neighbourhood closures in weakly locally compact sequential collectionwise Hausdorff spaces from the fixed-point property'
kind: implication
hypotheses: [sequential, collectionwise-hausdorff, fixed-point-property, weakly-locally-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_fixed
lean_proof: >-
  @TopologyByExample.ClosedPointRetraction.relative_fixed X t h1 h2 h3 (.inl h4)
---
## Statement

Let $X$ be a space with the
[fixed-point property](../properties/fixed-point-property.md).
If $X$ is [sequential](../properties/sequential.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and [weakly locally compact](../properties/weakly-locally-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The fixed-point property gives every point a
[closed specialisation](fixed-point-property-closed-specialization.md).
Apply the [sequential closed-point criterion](sequential-closed-points-compact-neighbourhoods.md).
$\blacksquare$
