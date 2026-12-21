---
value: true
status: lean
lean: TopologyByExample.EarringTorus.Example.orbits
---
First we justify the [choice of loop](index.md). Use the
[finite four-block space](../pinched-finite-order/index.md) whose
order complex has realisation $K$. The map from $K$ to this space
sends a point to the greatest vertex with positive weight in the
reversed order. It is
continuous since the preimage of an upper set consists of the points
having positive weight at some vertex in the set.

Subdivide an essential loop in the finite space so that each piece
lies in a principal upper set. Join the corresponding endpoint
vertices in $K$ by two edges via the least element of this upper set,
allowing constant paths. The new piece projects into the same upper
set with the same endpoints. The upper set contracts to its least
element, so the two paths there are homotopic relative to their
endpoints. The resulting edge loop in $K$ must therefore be essential.

The homeomorphisms preserving all open simplices act transitively
on each of them. Indeed, multiply each barycentric coordinate by
a positive constant and divide by the sum of the new coordinates.
For two points of the same open simplex use the ratios of the
target weights to the source weights on their common support and
$1$ elsewhere. Reciprocal factors give the inverse.

Each such homeomorphism $g$ fixes the vertices and restricts to a
homeomorphism of every edge. Use the induced change of parameter on
each traversal of an edge and any increasing change on each constant
piece. These fit together to give $k$. An interior parameter of any
nonconstant piece can be moved to its midpoint by moving its image
along the edge. Use the same $g$ on all the other pieces, including
repeated traversals. Thus endpoints and midpoints suffice.

For a pair $g,k$ as in the definition, take also a homeomorphism
$h$ of $I$ fixing both endpoints and a homeomorphism $e$ of the
earring fixing $o$. The maps
$$
y\mapsto g(y)\quad(y\in K),\qquad
c(r,t)\mapsto c(h(r),k(t)),\qquad
d(t,z)\mapsto d(k(t),e(z))
$$
respect all the identifications. They give a homeomorphism of $X$
since the inverse maps respect the same identifications.

On $K$ take one representative per open simplex. On the collar
and the attached earrings take the finitely many representatives
for $t$, independently moving $r$ to $0,\frac12$ or $1$ and $z$
to one of [two representatives](../hawaiian-earring/finitely-many-orbits.md).
Together these finite sets meet every orbit. $\blacksquare$
