---
name: 'Compact neighbourhood closures in core-compact sequential collectionwise Hausdorff spaces from a countable dispersion set'
kind: implication
hypotheses: [sequential, collectionwise-hausdorff, t0, countably-metacompact, has-countable-dispersion-set, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ClosedPointRetraction.relative_dispersion
---
## Statement

Let $X$ be a [countably metacompact](../properties/countably-metacompact.md)
[$T_0$](../properties/t0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [sequential](../properties/sequential.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and [core-compact](../properties/core-compact.md), then it is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Each point has a [closed specialisation](countably-metacompact-dispersion-closed-specialisations.md).
Apply the [sequential closed-point criterion](sequential-closed-points-compact-neighbourhoods.md).
$\blacksquare$
