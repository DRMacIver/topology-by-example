---
name: Recognising a triangulated two-sphere
kind: general
status: lean
lean: TopologyByExample.PL.SphericalSurface.sphere
---
## Statement

Let $K$ be a finite [simplicial complex](../glossary/simplicial-complex.md)
in which every face lies in a triangle, each edge lies in exactly
two triangles, and any two triangles can be joined by a sequence of
triangles in which each consecutive pair shares an edge. If the numbers of vertices, edges and triangles satisfy
$V-E+F=2$, then $|K|$ is homeomorphic to the two-sphere.

## Proof

Call edges lying in exactly one triangle of a family its *exposed edges*.
At each vertex the number of exposed edges is even. Indeed, each triangle
through the vertex contributes two to the total number of incidences
there, and every shared edge contributes two.

*Delete a vertex.* There is a vertex $v$, since the alternating sum is
two. Each triangle through $v$ has a partner across its opposite edge
which avoids $v$. Hence the remaining triangles generate the deletion
$D$ of $v$, and their exposed edges generate the link of $v$. Counting
incidences at $v$ shows that we have removed as many edges as triangles.
Removing the vertex itself leaves $D$ with alternating sum one.

The remaining triangles are still connected by shared edges. Colour
them by their components under edge adjacency and give each removed
triangle the colour of its partner. Across every edge avoiding $v$ the
two colours agree. At a neighbour $u$ of $v$, the edge $uv$ is now
the only possible exposed edge of any one colour through $u$. Parity
rules this out, so the original connectivity gives just one colour.

*Peel off triangles.* In any such finite edge-connected family with
at least two triangles and an exposed edge, some triangle has an exposed edge and can be removed
without disconnecting the remaining triangles. Start with any triangle
having an exposed edge. If its removal disconnects the family, there
are exactly two components, each attached across a single edge, since
the triangle has at most two neighbours. In either component there is
another exposed edge besides the attaching edge, by parity. The triangle
on that edge has an exposed edge in the original family. If removing
it again disconnects the family, continue in the component away from
the previous triangle. Everything outside the chosen component still
connects to the previous triangle. Hence each new component chosen is
strictly smaller, so the process terminates.

Stop peeling at one triangle. Each nonempty remainder has an exposed
edge where the last triangle was attached. Reversing the process,
attachment along two edges adds one triangle, one edge and no vertex.
Attachment along one edge adds one triangle, two edges and at most one
vertex. Thus the alternating sum never increases. It starts and ends
at one, so in every one-edge attachment the opposite vertex is new.

*Recover the disc.* Start with a triangle and view it as the cone on its
boundary by inserting an interior point $w$. At every step the exposed
edges form a polygon, and there is a homeomorphism onto its cone fixing
the boundary. Indeed, attaching $abc$ along $ab$ replaces $ab$ on the
polygon by $ac,cb$. Change the diagonal of the quadrilateral formed
by $wab$ and $abc$ to $wc$. For attachment along $ac,cb$, the edge
$ab$ is new, so the old polygon has more than three edges. Replace
$ac,cb$ by $ab$. The three triangles $wac,wbc,abc$ together form a
triangle $wab$ with an interior vertex $c$. These changes fix the outer
edges of the regions changed. They can be made by mapping the triangles
affinely into a convex quadrilateral or a triangle with an interior point.
This proves the assertion inductively.

Thus the deletion of $v$ is a disc with boundary the link of $v$.
The closed star of $v$ is another cone on this polygon, and the two
discs meet precisely in their common boundary. Identifying them with
the two hemispheres gives a sphere. $\blacksquare$
