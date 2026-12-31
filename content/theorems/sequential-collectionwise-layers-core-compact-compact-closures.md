---
name: 'Compact neighbourhood closures in core-compact sequential collectionwise Hausdorff spaces from countable dimension'
kind: implication
hypotheses: [sequential, collectionwise-hausdorff, t0, countably-metacompact, countable-dimensional, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_layers
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[$T_0$](../properties/t0.md) space of
[countable dimension](../properties/countable-dimensional.md).
If $X$ is [sequential](../properties/sequential.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and [core-compact](../properties/core-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Countable metacompactness and countable dimension supply
[closed specialisations](t0-countably-metacompact-countable-dimensional-closed-point.md)
in a $T_0$ space.
Apply the [sequential closed-point criterion](sequential-closed-points-compact-neighbourhoods.md).
$\blacksquare$
