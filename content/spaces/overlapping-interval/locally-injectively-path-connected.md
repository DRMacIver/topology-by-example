---
value: true
status: lean
lean: TopologyByExample.OverlappingInterval.locallyInjectivelyPathConnectedSpace
---
Every subbasic set $[-1, b)$ ($b > 0$) or $(a, 1]$ ($a < 0$) is an interval
containing $0$. Finite intersections of intervals containing $0$ are intervals
containing $0$, and any union of intervals containing $0$ is again an interval
containing $0$. Hence every nonempty open set $U$ is an interval. Since the
overlapping interval topology is
[coarser than the Euclidean topology](results/coarser-than-euclidean.md), the
straight segment $\gamma(t) = (1 - t)x + ty$ ($t \in I$) between any two
distinct points $x, y \in U$ remains inside $U$ and is injective and continuous
in the subspace topology. Every nonempty open set is therefore injectively path connected, so
the space is locally injectively path connected. $\blacksquare$
