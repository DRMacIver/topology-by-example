---
name: Monotone–light factorisation in dimension one with Gδ points
kind: general
concerns:
  properties: [dim-at-most-one, gdelta-points, compact, t2, second-countable, totally-disconnected]
status: lean
lean: TopologyByExample.CurveGdelta.factor
---
## Statement

Let $X$ have [$G_\delta$ points](../properties/gdelta-points.md) and
[$\dim X\le 1$](../properties/dim-at-most-one.md). Every continuous map
$f\colon A\to X$ from a compact second countable Hausdorff space factors as
$$
A\xrightarrow{p}Y\xrightarrow{q}X
$$
through a compact second countable Hausdorff space $Y$ of dimension at most
one. The maps are continuous, $p$ is surjective with connected fibres, and
$q$ has [totally disconnected](../properties/totally-disconnected.md) fibres.

## Proof

Since $X$ is [$T_1$](gdelta-points-implies-t1.md), the
[finite-dimensional factorisation](finite-dimensional-light-factorisation.md)
gives such maps with $Y$ compact Hausdorff. Images under $p$ of a countable
base of $A$ form a countable network on $Y$, so $Y$ is
[second countable](compact-hausdorff-countable-network-second-countable.md).
The [dimension bound for light maps](light-map-gdelta-dimension.md) applied
to $q$ now gives $\dim Y\le 1$. $\blacksquare$
