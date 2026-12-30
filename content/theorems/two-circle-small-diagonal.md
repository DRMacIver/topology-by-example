---
name: 'The two-circle construction preserves and reflects small diagonals'
kind: general
concerns:
  properties: [small-diagonal, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.Bands.diagonal
---
## Statement

Let the space $X$ of centres in the
[two-circle construction](two-circle-real-charts.md) be
[$T_1$](../properties/t1.md), and place the intervals on the circles as for the
[theorem on closed neighbourhoods](two-circle-regular-points.md). The
resulting space $Y$ has a [small diagonal](../properties/small-diagonal.md)
if and only if $X$ does.

## Proof

The closed copy of $X$ [inherits a small diagonal](small-diagonal-injections.md)
from $Y$ whenever $Y$ has one.

Conversely, the two circles are metrizable, so each has a
[$G_\delta$ diagonal](../properties/gdelta-diagonal.md) and hence
a [small diagonal](gdelta-diagonal-implies-small-diagonal.md).
Each is open and also $F_\sigma$ in $Y$. Indeed, on each circle
[all but countably many points](two-circle-regular-points.md)
have a closed neighbourhood contained in the circle. That set of
points is Lindelöf by second countability, so countably many such
closed neighbourhoods suffice. The remaining points are closed
singletons since $Y$ is locally Hausdorff.

The [open $F_\sigma$ family test](small-diagonal-open-fsigma-family.md)
now applies to the two circles, whose joint complement is $X$.
$\blacksquare$
