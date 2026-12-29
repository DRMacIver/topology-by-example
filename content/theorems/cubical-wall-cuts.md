---
name: An innermost cut between transverse cubical walls
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.innermost
---
## Statement

Let $X$ be a metric space with coordinates $\pi\colon X\to\mathbb R^3$
which map some open ball about each point isometrically onto the
open ball of the same radius about its image. Use the maximum norm
on $\mathbb R^3$. In $\mathbb R^3$ itself take $\pi$ to be the identity.

A *cubical wall* $S$ is a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) set with the following
local models and compatibility conditions.

* At $x\in S$, use the [wall of a monotone selection of octants](cubical-wall-chart.md)
  centred at $\pi(x)$, in a neighbourhood of $x$. The closed
  selected side is the union of the closures of the selected
  octants. The other closed side uses the remaining octants.
* Axis $i$ is *active* at $x$ if changing just this sign changes
  membership in the selection for some octant. At such points
  $\pi(x)_i$ must be rational and the preferred sign must depend
  only on $i$ and $\pi(x)_i$.
* For each $i$, the restriction of $\pi$ to the set of points
  where $i$ is active must be injective.

The *cubical Euler characteristic* is
$$
\chi(S)=\sum_{x\in S}\left(1-\frac{r_x}{2}+\frac{q_x}{4}\right),
$$
where $r_x$ counts the coordinate rays and $q_x$ the open coordinate
quadrants based at $x$ lying locally in $S$. Only finitely many
terms are nonzero.

Two such walls are *transverse* if at each common point their
active axes are disjoint. Let $S,T$ be transverse cubical walls
of Euler characteristic two with $S\cap T\ne\varnothing$.
There is a connected component $C$ of $S\cap T$ and a splitting
$$
S=A\cup B,\qquad A\cap B=C,\qquad A\cap T=C
$$
into compact connected sets. Locally along $C$, the two sets are
the parts of $S$ on the two closed sides of $T$.

## Proof

*Local geometry.* An active axis is exactly the normal axis of
some incident quadrant in the wall. Indeed the quadrant separates
the two octants whose labels differ at that axis. At nearby points
the model restricts by fixing the signs of the nonzero coordinate
differences. Hence no new active axes appear, and each retained
active axis keeps its level. Compactness gives only finitely many
active levels on each axis.

With the preferred signs fixed, a wall determines the selection.
The octant with all signs preferred is selected. Crossing to a
neighbouring octant changes membership exactly when the intervening
quadrant belongs to the wall. Thus the selected sides used in
different local models agree as germs along the wall. They can be
used together on a neighbourhood of the wall. Indeed, shrink a
finite cover by model neighbourhoods to closed subsets whose
interiors still cover, and take the union of the selected sides
on those closed subsets. Near each wall point only pieces containing
it need be considered.

The [octant chart](cubical-wall-chart.md) identifies the wall locally
with a plane. At a crossing one wall uses only a single axis,
and the other uses one or both remaining axes. The first wall is
a coordinate plane. The second is a product in the first wall's
normal direction, with a straight or bent line in the plane.
Thus the intersection is locally a line and the two local pieces
on either side are half-planes up to a change of coordinates.
The intersection has finitely many components, since these are
open in the compact intersection.

*The grid and its edge criterion.* Take a sufficiently small
mesh $h=1/N$ with all active levels of both walls in $h\mathbb Z$.
The coordinate grid gives a finite square decomposition on each
wall. To see this, work in finitely many model balls whose smaller
concentric balls still cover. Take the mesh small enough that any
grid cube meeting a smaller ball fits inside its chart. Each model
is a union of grid cells there, since all its defining planes are
grid planes. Lifts of incident cells agree on overlaps by local
isometry. At any grid vertex on the wall its model holds throughout
the open ball of radius $h$, since the other grid levels lie
outside this ball.

At points where some axis is inactive the local figure is a
product along that axis and the summand in $\chi$ is zero.
The remaining points are grid vertices. Summing at all vertices
gives $v-e+f$ for the numbers of vertices, edges and squares,
since an edge has two ends and a square four corners.

Work over $\mathbb F_2$. Each edge lies on two squares, and the
squares are connected by successive shared edges. Indeed around
a vertex the incident quadrants form a connected fan since a
small punctured disc on the wall is connected. Thus squares
sharing a vertex are linked through edges, and connectedness
of the wall suffices. The edge graph is connected as well.

The map from edge labels to their sums around the squares has
rank $f-1$. A relation between the sums must give equal
coefficients to any two squares sharing an edge, and the sum
of all rows is zero. Differences of vertex labels give a
$(v-1)$-dimensional subspace of the kernel. Thus $\chi\le2$,
with equality precisely when every edge labelling summing to
zero around each square is the difference of vertex values.
Call these vertex values a *potential*. The same calculation on
a connected piece with boundary gives $\chi\le1$ if it has a
boundary edge. The fan at a boundary vertex is still connected,
and an edge incident to just one square forces the coefficient
of that square to vanish in every relation.

*Cutting along one component.* Take any component $C$ of the
intersection. Refine the mesh so that every square of $S$
meeting $C$ lies in a crossing chart meeting no other component.
The curve $C$ is a union of grid edges. On $S$ label an edge
by $1$ if one end belongs to $C$ and the other lies strictly
on the selected side of $T$, and by $0$ otherwise.

On a square meeting $C$ the open square lies on one strict side
of $T$, since it misses the intersection. Every vertex outside
$C$ lies on that same side. The edge labels on the square are
therefore either zero throughout or the differences of the
indicator of $C$ at its vertices. Their sum is zero in either
case. By the edge criterion there is a potential, which is
constant on $C$ and may be taken to vanish there.

Colour $S\setminus C$ by two values. On squares meeting $C$ use
the two strict sides of $T$, with colour $1$ on the selected side.
Elsewhere use the common potential of the vertices of each square.
These prescriptions agree on shared faces away from $C$. Indeed
on a square meeting $C$ the potential at each vertex outside $C$
is exactly the side colour, by the edge differences and the
normalisation on $C$. This gives a locally constant colouring.

Adjoin $C$ to each colour class to form $A,B$. They are compact
and connected. A separation of one of them would have to put $C$
in one part and would therefore separate $S$ by adjoining the
other half to that part. Each half has boundary edges on $C$,
so has Euler characteristic at most one. The two characteristics
sum to two by counting the common cells, since each vertex of
$C$ has two incident edges in $C$ and hence $\chi(C)=0$.
Thus each half has Euler characteristic one.

*Choosing the cut.* Among all cuts and choices of half $A$,
minimise the number of intersection components meeting $A$.
If another component $F$ meets $A$, then $F$ lies in $A\setminus C$
by connectedness. Cut along $F$. The old half $B$, being connected
and disjoint from $F$, lies on one side. The new half on the
other side misses $B$ and is contained in $A$. It misses $C$
and hence meets strictly fewer components, a contradiction.
$\blacksquare$
