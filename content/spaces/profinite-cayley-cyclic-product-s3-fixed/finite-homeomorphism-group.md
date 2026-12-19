---
value: false
status: lean
lean: TopologyByExample.Cayley.Compact.Profinite.infinite
lean_proof: >-
  TopologyByExample.Cayley.Compact.Profinite.infinite
    (TopologyByExample.Cayley.Compact.Profinite.CyclicProduct × TopologyByExample.Cayley.Compact.Profinite.DiscreteTriangle) 1
---
The full homeomorphism group consists of the simultaneous left
translations by elements of $G$.

*Recovering the vertices.* Away from the vertices the quotient is
homeomorphic to an open subset of the product.
Its connected components are precisely the individual edges with
both endpoints removed. The edge index space is totally disconnected,
and the twice punctured square is connected. The part of the base
square with positive first coordinate meets every attached tree and,
together with them, forms a connected dense subset of the edge.

To recognise vertices, consider the component of a point $x$ in an
open neighbourhood, with $x$ then removed. At a nonvertex this set has at most countably
many components for every sufficiently small open neighbourhood. Indeed one may stay in the vertex complement. Within
its single edge the component before deletion is open in $K$ by local
connectedness. After deletion the remaining components are again
open in $K$, hence countably many by second countability.

At a source vertex take any open neighbourhood missing all target
vertices. Such neighbourhoods exist since the target vertices form a
compact set, the image of the second marked points. The source
projection there is continuous by the quotient construction.
As $B$ is totally disconnected, the component through the vertex
contains no other vertex. It meets every incident edge away from the
endpoints, since $K$ is locally connected and has no isolated points.
Varying $j$ gives uncountably many such edges. After deleting the
vertex no connected subset can meet two of these twice punctured edges, so
there are uncountably many components. At a target vertex use
neighbourhoods missing all sources and project onto the target.

*Recovering the labels.* Homeomorphisms therefore preserve the
vertices and permute the
closures of the components off them. These closures are embedded
copies of $K$ by compactness and the [Hausdorff property](metrizable.md).
Rigidity forces each such map of squares to preserve the square
coordinate. Thus the marked point $p(0)$ must go to the target,
and the other marked point to the source. Injectivity of $t$ then
forces equality of the labels. The tags distinguish the
extra vertex on each side, so both extra vertices are fixed.

*Determining the action.* Let $p,q$ be the two permutations induced on $G$. The difference
coordinate gives $p(g)^{-1}q(h)=g^{-1}h$ for all $g,h\in G$.
Taking $g=h$ gives $p=q$, and taking $g=1$ shows that both are
left translation by $p(1)$. The endpoints and label determine
each edge uniquely. Conversely every left translation acts on both
vertex classes, fixing the extra vertices, and preserves all labels. It induces a homeomorphism of the quotient by leaving
the remaining coordinates unchanged. These translations form
the infinite group $G$. $\blacksquare$
