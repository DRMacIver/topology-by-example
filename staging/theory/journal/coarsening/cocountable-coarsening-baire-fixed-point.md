---
name: Connectedness and fixed points after coarsening a sequential Baire space
kind: general
concerns:
  operators: [cocountable-coarsening]
  properties: [sequential, unique-sequential-limits, gdelta-points, baire, connected, has-isolated-point, fixed-point-property]
status: lean
lean: TopologyByExample.CocountableAt.fixed_and_connected_of_baire
---
## Statement

Suppose $X$ is a [sequential](../properties/sequential.md)
[Baire space](../properties/baire.md) with
[unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md).
For $p\in X$ let $Y$ be the [cocountable coarsening](../operators/cocountable-coarsening.md)
at $p$. The following are equivalent.

1. $Y$ is [connected](../properties/connected.md).
2. Every isolated point of $X$ equals $p$.
3. $Y$ has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

*Connectedness rules out other isolated points.* Uniqueness of limits for constant sequences gives $T_1$.
An isolated point other than $p$ would remain a proper clopen
singleton, so (1) implies (2).

*Fixed points.* Assume (2). A continuous self-map $f$ moving $p$ is
[originally continuous and constant off a countable set](cocountable-coarsening-continuous-between.md).
More precisely, the set where $f$ differs from $f(p)$ is countable
and open in $X$. Each of its points is nonisolated, so its singleton
is nowhere dense. By the Baire property the exceptional set is
empty. The constant value is fixed, proving (3).

*Connectedness.* A partition into two nonempty clopen sets would give a continuous
self-map without fixed points by sending each part to a point
of the other. Thus (3) implies (1). $\blacksquare$
