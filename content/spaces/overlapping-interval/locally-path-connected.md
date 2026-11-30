---
value: true
status: lean
lean: TopologyByExample.OverlappingInterval.instLocallyPathConnectedSpace
---
We show that every nonempty open set $U$ is path connected. Then the open
neighbourhoods of a point form a base of path connected neighbourhoods at it.

Since [every nonempty open set contains $0$](results/nonempty-open-sets-contain-zero.md),
$0 \in U$. Let $y \in U$, and let $\gamma(t) = ty$ for $t \in [0, 1]$. As a map
into $[-1, 1]$ with the Euclidean topology, $\gamma$ is continuous, and
[the topology of $X$ is coarser](results/coarser-than-euclidean.md), so $\gamma$ is
continuous as a map into $X$. It runs from $\gamma(0) = 0$ to $\gamma(1) = y$, and
it stays in $U$, since [every open set is star-shaped about $0$](results/open-sets-star-shaped.md).
So every point of $U$ is joined to $0$ by a path in $U$, and $U$ is path connected.
$\blacksquare$
