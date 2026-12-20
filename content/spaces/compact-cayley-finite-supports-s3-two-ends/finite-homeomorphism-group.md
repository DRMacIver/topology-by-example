---
value: false
status: lean
lean: TopologyByExample.Cayley.Compact.Ends.infinite
lean_proof: >-
  TopologyByExample.Cayley.Compact.Ends.infinite
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) TopologyByExample.Cayley.Compact.Ends.Pair
---
Away from the vertices the quotient is an open subset of the product.
Its connected components are precisely the individual edges with
both endpoints removed. The edge index space is totally disconnected,
and the twice punctured square is connected. The part of the base
square with positive first coordinate meets every attached tree and,
together with them, forms a connected dense subset of the edge.

To recognise vertices, consider the component of a point $x$ in an
open neighbourhood, with $x$ then removed. At a nonvertex this set
has at most countably many components for every sufficiently small
neighbourhood. Indeed one may stay in the vertex complement. Within
its single edge the component before deletion is open in $K$ by local
connectedness. After deletion the remaining components are again
open in $K$, hence countably many by second countability.

At a source vertex, choose an open neighbourhood disjoint from the
compact set of target vertices. The source projection is continuous
there and $B$ is totally disconnected, so the component through the
vertex contains no other vertex. It meets each incident edge away from
the endpoints since $K$ is locally connected and has no isolated points.
The two projections of $R$ onto $B$ have compact images containing the
dense set $G$. Thus every vertex has an incident edge, and varying $j$
gives uncountably many. Once we delete the vertex, no connected subset
of what remains can meet two distinct edges. The same argument applies
to target vertices.

Homeomorphisms therefore preserve the vertices and permute the
closures of the components off them. These closures are embedded
copies of $K$ by compactness and the [Hausdorff property](metrizable.md).
Rigidity fixes their square coordinates. Thus source, target and
both label coordinates are preserved. On each vertex side the
ordinary vertices are exactly the isolated points of that side,
which is a copy of $B$ by compactness and the quotient construction.

Let $p,q$ be the two permutations induced on $G$. Between ordinary
vertices $g,h$ the first label is uniquely $\ell(g^{-1}h)$ because
both are isolated in $B$. Hence $p(g)^{-1}q(h)=g^{-1}h$.
Taking $g=h$ gives $p=q$, and taking $g=1$ shows that both are
left translation by $p(1)$. This specifies the homeomorphism on the
dense union of ordinary edges. Conversely every left translation
extends to $B$ by translating the finite coordinate on the ends.
Acting simultaneously on the two vertex coordinates preserves $R$
and gives a homeomorphism of the quotient. These translations form
the infinite group $G$. $\blacksquare$
