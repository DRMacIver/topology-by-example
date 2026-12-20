---
name: Well-filteredness from sequential compactness of compact subsets and $G_\delta$ points
kind: general
concerns:
  properties: [unique-sequential-limits, gdelta-points, compact, sequentially-compact, well-filtered]
status: lean
lean: TopologyByExample.wellFiltered_of_US
---
## Statement

Suppose $X$ has [unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md).
If every [compact](../properties/compact.md) subset is
[sequentially compact](../properties/sequentially-compact.md),
then $X$ is [well-filtered](../properties/well-filtered.md).

## Proof

Apply the [countable intersection criterion](countable-intersections-us-well-filtered.md).
Suppose a subspace $F$ contains distinct points $x$ and $y$.
Write $\{x\}$ as the intersection of countably many open sets.
Each meets $F$, as does $X\setminus\{x\}$, which is open since
[$X$ is $T_1$](unique-sequential-limits-implies-t1.md).
The traces of all these sets on $F$ have empty intersection.
$\blacksquare$
