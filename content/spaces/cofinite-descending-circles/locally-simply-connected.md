---
value: false
status: lean
lean: TopologyByExample.CofiniteDescendingCircles.not_localSimple
---
Let $W$ be open in $X$. A path in $q[W]$ lifts to $W$ with any prescribed
lifts of its endpoints. Assign distinct available labels at interior
times as in the [contraction argument](lc.md). Continuity follows
because the projection is continuous and every point has closed
inverse image.

If $W$ is simply connected, then $q[W]$ is path connected. Lift two
paths with common endpoints to paths with common endpoints in $W$.
A homotopy between the lifts relative to the endpoints projects to
one between the original paths. Thus $q[W]$ is simply connected.

Since $q$ is open and onto, a simply connected open neighbourhood
at every point would give one at every point of the
[descending circles](../descending-circles/weakly-locally-simply-connected.md).
This is impossible. $\blacksquare$
