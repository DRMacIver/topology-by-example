---
name: Recognising three-dimensional Euclidean charts by vertex links
kind: general
concerns: {properties: [locally-n-euclidean]}
status: lean
lean: TopologyByExample.PL.three_iff_spherical_restrictions
---
## Statement

For a [simplicial complex](../glossary/simplicial-complex.md) $K$,
every point of $|K|$ has an [open neighbourhood homeomorphic to an open
subset of $\mathbb R^3$](../properties/locally-n-euclidean.md) if and
only if $K$ is locally finite and every vertex link satisfies the
following conditions.

* Each face lies in a triangle and each edge belongs to exactly two triangles.
* Any two triangles can be joined by a sequence of triangles in which
  each consecutive pair shares an edge.
* The numbers of vertices, edges and triangles satisfy $V-E+F=2$.

## Proof

*The link conditions give charts.* At each vertex the link is a
[two-sphere](simplicial-spherical-surface.md). Its cone, the closed
star, is a closed three-ball. The open star omits the base of the cone
and hence gives a chart. The open stars cover the realisation.

*Charts give the link conditions.* Three-dimensional charts give
compact neighbourhoods, hence [local finiteness](simplicial-local-compactness.md).
Every face lies in a maximal one. The relative interior of a maximal
$d$-simplex is open, since it is its own open star. A chart
there identifies a nonempty open set in its affine $\mathbb R^d$ with
an open set in $\mathbb R^3$. Invariance of dimension gives $d=3$.

For a face $s$ consider its barycentre $b$ as a vertex of the
[barycentric subdivision](../glossary/simplicial-complex.md). Write $D_s$
for the link of this vertex in the subdivision. Its simplices are
chains of proper nonempty subfaces and strict cofaces of $s$, allowing
either part of a chain to be empty.

The realisation of $D_s$ has the [homotopy type](../glossary/homotopy-and-retract.md)
of a two-sphere. Indeed the open star of $b$ is a finite open cone,
with radius one minus the weight at $b$. Since $D_s$ is finite,
truncations about $b$ give a neighbourhood base. Interleave
two such cones and two open balls centred at $b$ in a single chart,
so that
$$
C_1\subset B_1\subset C_2\subset B_2.
$$
Puncture all four sets at $b$. The inclusions from the smaller to the
larger cone and from the smaller to the larger ball are homotopy
equivalences by radial contraction to a common level in each pair.
Thus the middle inclusion has both a left and a right inverse up to
homotopy, obtained from inverses to these two composites. The punctured
$C_2$ retracts by deformation onto a copy of $|D_s|$ at fixed positive
radius, and the punctured $B_1$ onto a sphere.

We use the fact that the alternating simplex count of a finite complex
equals its [Euler characteristic](../glossary/singular-homology.md).
Attach the simplices in order of dimension. When a closed $k$-simplex
is attached along its boundary, excision along a collar of the boundary
reduces the relative rational homology to that of the simplex modulo
its boundary. This is one copy of $\mathbb Q$ in degree $k$ and zero
elsewhere, also for the addition of a vertex when $k=0$. By the long
exact sequence the alternating dimension sum changes by $(-1)^k$.
Thus each $D_s$ has the [Euler characteristic two of the sphere](../spaces/sphere/euler-characteristic-zero.md).

For a triangle $s$, the proper subfaces give a subdivided circle.
Each tetrahedron containing $s$ contributes a cone on this circle,
and these cones meet along the circle. The alternating count starts at
zero and increases by one per cone. It must be two, so each triangle
belongs to exactly two tetrahedra.

For an edge $s$, the link is nonempty because $s$ lies in a tetrahedron.
Here $D_s$ is the *suspension* of the subdivided link of $s$, the union
of two cones on it glued along their bases, with the endpoints of $s$
as poles. A separation of the link would retract it onto two points,
one chosen on each side. Extending the retraction over both cones
would make a circle a retract of $|D_s|$. Its
[nonzero first rational homology](../spaces/circle/euler-characteristic-zero.md)
would then inject into the [zero first rational homology of the sphere](../spaces/sphere/euler-characteristic-zero.md).
Thus the link is connected.

For a vertex $v$, $D_{\{v\}}$ is the subdivision of its link $L$.
Thus $|L|$ is connected and $V-E+F=2$. Maximal faces of $L$ are
triangles and its edges have two incident triangles by the
tetrahedron count above. Triangles through a vertex $u$ of $L$
correspond to edges of the link of $u$ in $L$. This is the connected
link of the edge $\{u,v\}$ in $K$. Consecutive edges sharing a
vertex give triangles sharing an edge through $u$. Consequently
different edge-adjacency classes of triangles could share no vertices.
Their realisations would separate $|L|$, so there is only one class.
$\blacksquare$
