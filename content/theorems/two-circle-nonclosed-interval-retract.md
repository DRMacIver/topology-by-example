---
name: Two-circle spaces with an isolated centre have a nonclosed retract
kind: general
concerns:
  properties: [closed-retracts, t1]
status: lean
lean: TopologyByExample.HalfLineBridges.SmallArcs.not_closed_retracts
---
## Statement

Let the space of centres in the
[two-circle construction](two-circle-real-charts.md) be
[$T_1$](../properties/t1.md) with an isolated point $i$, and place the
intervals on the circles as for the
[theorem on closed neighbourhoods](two-circle-regular-points.md).
Then the resulting space has a
[nonclosed retract](../properties/closed-retracts.md).

## Proof

Let $g:\mathbb R\to A$ be the chart of the first circle $A$, translated
so that $L_i=g((0,4))$ with its given coordinates. Use the tent function
$$
u(t)=\max(0,\min(t,2-t)).
$$
Define $f(g(t))=u(t)$ and set $f=0$ elsewhere.

This function is continuous on the first circle. It vanishes on
the second, since the identifications use only coordinates larger
than $2$. Any centre other than $i$ has a neighbourhood missing
all points assigned to $i$, by the $T_1$ hypothesis and the support
of the curves. At $i$ one side of its chart is sent constantly to
zero and on the other side $f$ tends to zero with the coordinate.
Thus $f$ is continuous everywhere.

Now $0\le f\le1$ and $f(g(t))=t$ on $[0,1]$. Hence $g\circ f$ is
a retraction onto $g([0,1])$. This interval contains $g(0)$ in the
first circle and misses the centre $i$, although $g(t)$ approaches
$i$ as $t$ tends to $0$ from above. $\blacksquare$
