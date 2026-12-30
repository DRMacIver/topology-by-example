---
name: 'The two-circle construction preserves the closed Gδ property'
kind: general
concerns:
  properties: [gdelta-space, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.gdelta_transfer
---
## Statement

Suppose the space $X$ of centres in the
[two-circle construction](two-circle-real-charts.md) is a
[$T_1$](../properties/t1.md) [$G_\delta$ space](../properties/gdelta-space.md),
and place the intervals on the circles as for the
[theorem on closed neighbourhoods](two-circle-regular-points.md).
Then the resulting space $Y$ is a $G_\delta$ space.

## Proof

Let $U$ be open in $Y$. The trace $U\cap X$ is a countable union of
closed sets in $X$, hence in $Y$ since $X$ is closed.

On $U\setminus X$, [all but countably many points](two-circle-regular-points.md)
have a closed neighbourhood contained in $U$. These points form a
Lindelöf subspace, since they are covered by two subspaces of circles.
So countably many such closed neighbourhoods suffice. The remaining
countably many points are themselves closed singletons because $Y$
is locally Hausdorff. Thus $U$ is a countable union of closed sets.
$\blacksquare$
