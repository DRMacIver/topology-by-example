---
name: Bounding the positive rational Betti numbers
order: 1
status: lean
lean: TopologyByExample.PolygonCover.rational_bounds
---
## Statement

In positive degrees the rational homology of $X$ vanishes except
possibly in degree two, where its dimension is at most two.

## Proof

*Reducing the graph.* The [sign characters](../../../theorems/cubical-graph-quotient-homology.md)
trivial on $G$ are indexed by $u\in\mathbb F_2^4$, with supports
$$
S(u)=\{i:u\cdot\lambda_i=1\}.
$$
The [deletion rules](../../../theorems/cubical-graph-character-deletion.md)
first remove all vertices outside $S(u)$. If one of the two polygons
meets $S(u)$ in a nonempty path, successively remove endpoints from
that path until one vertex remains. Its closed neighbourhood contains
all the remaining vertices, which can therefore be deleted. The space
on one vertex is an interval, contributing no positive homology.
The empty support also contributes none.

Write a vector $(a,b,c,d)$ as $a+2b+4c+8d$. Directly from the labels
one finds a nonempty path in the pentagon for
$u=3,4,6,7,8,9,10,12,14,15$, and in the heptagon for $u=1,2,11,13$.
For $u=5$ the support is $\{0,2,5,7,8,10\}$. Delete $8$, whose closed
neighbourhood equals that of $7$.

*The remaining space.* Put $A=\{0,2\}$, $B=\{5,7,10\}$.
All edges between them are present, with none within either set.
The resulting cubical space $Z$ is the product of a square boundary
$S^1$ on $A$ and the edge graph $Y$ of a cube on $B$. The homology
we seek in positive degrees is the subspace of $H_*(Z;\mathbb Q)$
negated by each of the five coordinate reflections.

The open sets in $Y$ where $x_{10}<1/2$ and $x_{10}>-1/2$ retract
onto the two end squares. Their intersection consists of four open
intervals. Mayer–Vietoris gives vanishing above degree one and Euler
characteristic $0+0-4=-4$. As $Y$ is connected, $b_1(Y)=5$.
Taking the product with a circle gives
$b_1(Z)=6$, $b_2(Z)=5$ and vanishing above degree two.

*Projections.* The two factor projections jointly detect degree one.
Indeed, inclusion of either factor at a chosen point of the other
splits its own projection and is killed by the other on $H_1$,
and the dimensions add up. Each projection omits a coordinate,
so it kills classes negated by every reflection.

In degree two use the three projections retaining $A$ and two
elements of $B$. Each target is a two-torus. Fixing the missing
coordinate at $1$ gives a section. Composing this section with a
different projection factors through the space on $A$ and one
vertex of $B$, a cylinder with zero second homology. Thus the three
induced maps together surject onto $\mathbb Q^3$. Again each kills
every class negated by all reflections. The dimension sought is
therefore at most $5-3=2$. $\blacksquare$
