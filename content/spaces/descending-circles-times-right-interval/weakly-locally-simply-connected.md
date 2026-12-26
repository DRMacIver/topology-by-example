---
value: false
status: lean
lean: TopologyByExample.DescendingCircles.not_weak_prod_rightInterval
---
Each neighbourhood $U$ of $p$ in $D$ has a
[four-point circle as a retract](../descending-circles/results/retracts.md).
For the least $n$ with $r_n\in U$, the circle consists of
$p,r_n,u_n,v_n$. In the [specialisation order](../descending-circles/t0.md),
every point of this circle except $r_n$ is greater than or equal to $p$.

The only neighbourhood of $0$ in $J$ is $J$ itself, so $0$ is least
in its specialisation order. By
[lifting the retraction](../../theorems/lifting-neighbourhood-retracts.md),
every neighbourhood of $(p,0)$ in $D\times J$ has a retract homeomorphic
to the [pseudocircle](../pseudocircle/index.md).

The pseudocircle has
[two paths with the same endpoints that are not homotopic relative to them](../pseudocircle/simply-connected.md).
A homotopy between their copies fixing both endpoints in the neighbourhood
would retract to such a homotopy in the pseudocircle. Thus no such
neighbourhood is simply connected.
$\blacksquare$
