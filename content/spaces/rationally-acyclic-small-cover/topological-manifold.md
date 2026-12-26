---
value: true
status: lean
lean: TopologyByExample.CubeManifold.small_manifold
---
Use the [chart criterion](../../theorems/cubical-graph-manifold.md)
and the [clique condition](cw-complex.md). For the graph formed
from four disjoint pairs by joining every two vertices in different
pairs, $F_\Gamma$ is $\mathbb R^4$ in positive and negative coordinates.
Within each pair at most one of the two coordinates is nonzero.

For an edge $ab$, subdivide by a new vertex $c$ joined to the
endpoints and their common neighbours. In the description of
$F_\Gamma$ by nonnegative coordinates, subtract
$m=\min(u_a,u_b)$ from both endpoint coordinates and give $c$
the coordinate $m$. At most one endpoint now has positive
coordinate, and if $m>0$ all other positive coordinates are at
common neighbours. The inverse adds $u_c$ to both endpoints
and discards coordinate $c$. These maps are continuous.

Take the four initial pairs $(0,2),(1,3),(5,7),(6,8)$.
Subdivide first $30$ by $4$, then $85$ by $9$, and finally $05$
by $10$. The resulting graph is the defining graph and its space
of nonnegative coordinates is still homeomorphic to $\mathbb R^4$.
$\blacksquare$
