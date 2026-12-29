---
name: Clearing the edges of a cubical wall with two fixed points
kind: general
concerns: {properties: [compact, connected]}
status: lean
lean: TopologyByExample.FixedPointIndex.Cubical.Sphere.clear_bypasses
---
## Statement

Let $S\subseteq\mathbb R^3$ be a
[cubical wall of Euler characteristic two](cubical-wall-cuts.md),
and let $a,b\in S$ have rational coordinates. Let $B$ be compact.
Suppose $S\cap B$ is covered by two disjoint compact sets
$B_0,B_1$. For $i=0,1$ suppose there is a compact connected set
$K_i\subseteq S$ containing $a,b$ and missing $B_i$.

Let $O$ be an open set containing $S\setminus\{a,b\}$.
Let $P\subseteq S$ lie in finitely many lines each given by
fixing two coordinates to rational values. There is a
homeomorphism $g$ of $\mathbb R^3$ supported in a compact subset
of $O$ and given by [finitely many affine formulas](finite-affine-shear.md)
such that
$$
g(S)=S,\qquad g(a)=a,\qquad g(b)=b,\qquad g(B)\cap P=\varnothing.
$$

## Proof

*Finding an initial route.* Use a fine cubical grid on $S$ as in
the [wall cutting argument](cubical-wall-cuts.md). Choose the mesh
to divide all the specified rational levels, including the
coordinates of $a,b$. Thus $a,b$ are vertices and $P$ is in the
union of the edges. Take the mesh so small that no square meets
both $B_0$ and $B_1$, or both $B_i$ and $K_i$ for either $i$.
This is possible by compactness and disjointness.

Call an edge *clear* if it misses $B$. We show that clear edges
connect $a$ to $b$. Label each vertex reachable from $a$ by clear
edges with $1$ and every other vertex with $0$, allowing the empty
route. Work modulo two. Label each edge by the sum of the labels
at its ends. An edge with nonzero label meets exactly one of
$B_0,B_1$. For each $i$ retain just the labels of edges meeting
$B_i$, setting all others to zero. Each resulting labelling sums
to zero around each square, since the original did and no square
meets both sets.

By the edge criterion in the wall cutting argument each labelling
is the difference of vertex values. For the $i$th labelling the
vertex values agree at $a$ and $b$. Indeed all squares meeting
$K_i$ have constant values on their vertices, since they miss
$B_i$. Squares meeting one another share a vertex, and the squares
meeting $K_i$ form a connected family under this adjacency.
Otherwise their intersections with $K_i$ would give a separation
into two nonempty relatively closed sets. The sum of the two
vertex functions therefore agrees at $a,b$. It differs from
the original vertex labelling by a constant since the whole
edge graph is connected. This proves reachability of $b$.

*Reaching every vertex.* Allow changes of $B$ by homeomorphisms
as in the statement, keeping $b$ reachable from $a$. We can
compose such changes and [take inverses](finite-affine-inverse.md).
Choose one maximising the number of reachable vertices, and
write $B'$ for the current image. If some vertex is unreachable,
there is an edge $[x,y]$ with $x$ reachable and $y$ unreachable.
The point $x$ misses $B'$ since every reached vertex lies on a
clear edge or is $a$, which misses both $B_i$ and is fixed.

By [segment compression](cubical-wall-compression.md) send
$[x,y]$ into a neighbourhood of $x$ missing $B'$. Use the open
set obtained from $O$ by removing the reached vertices and all
clear edges between them. It contains $[x,y]\setminus\{x\}$, since
different edges can meet only at endpoints. Applying the inverse
to $B'$ clears the edge and preserves the previous routes and the
two fixed points. This contradicts maximality.

*Clearing every edge.* Now maximise the number of clear edges
while keeping all vertices reachable. If uncleared edges remain,
some square has precisely one. To see this, take the linear map
over $\mathbb F_2$ from labels on uncleared edges to their sums
on the squares touching such edges, with zero labels elsewhere.
Its kernel is zero by the edge criterion, since any potential is
constant along the connected clear graph. Each edge occurs in
two squares, so the sum of the output coordinates is always zero.
There must be strictly more touched squares than uncleared edges.
Counting incidences gives the claim.

Write the chosen square as $p(s)+tw$ for $0\le s,t\le1$, with
$p$ traversing the uncleared edge. The compact set of parameters
mapping into $B'$ lies in $(0,1)\times[0,1)$. Let $C$ be its
projection onto the first coordinate, and choose $c<1$ larger
than every second coordinate in it.

Use the [flattening chart](cubical-wall-compression.md) at $p(0)$.
The local model holds throughout the open cube of mesh radius
about $p(0)$, which contains the points with $0<s<1$, $0\le t<1$.
Translate $p(C)$ by $cw$ there, excluding all other edges and
all vertices from the support and keeping the support inside $O$.
This is possible since the prescribed tracks lie on the open
edge or in the interior of the square. The other points of the
open edge move by some fraction of $cw$, so they too end outside
$B'$. The inverse change to $B'$ increases the number of clear
edges, a contradiction. Thus the whole edge graph can be cleared,
including $P$. $\blacksquare$
