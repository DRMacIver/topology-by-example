---
value: false
status: lean
lean: TopologyByExample.OscillatingCylinder.infinite_orbits
---
For $0<x<1$, the fibre $f^{-1}(x)$ is finite. On each gap between
successive positive points of $K$, the graph of $f$ forms a triangle
whose height is the length of the gap. Only finitely many gaps reach
level $x$, and $f$ is strictly increasing on $[1/2,1]$. The fibre sizes
are unbounded, since any finite collection of these triangles meets
every sufficiently small positive level.

Delete the point $x$ of the base, and let $m$ be the size of its fibre.
Cover the complement $Y$ by the open set $U$ projecting away from $x$
and the open set $V$ of points of positive height. Here the projection
is the first coordinate in the cube model. The first set retracts by
vertical contraction onto the base minus $x$, the second onto the top
edge. Their intersection retracts onto the top edge with $m$ points
removed. All three retractions are deformation retractions.

Over $\mathbb Q$, Mayer–Vietoris gives an exact sequence
$$
0\longrightarrow H_1(Y)\longrightarrow H_0(U\cap V)
\longrightarrow H_0(U)\oplus H_0(V).
$$
The last two vector spaces have dimensions $m+1$ and $3$. Thus the
first Betti number of $Y$ is finite and at least $m-2$. These numbers
are unbounded, while points in a common orbit have homeomorphic
complements. $\blacksquare$
