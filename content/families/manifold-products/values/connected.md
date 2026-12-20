---
property: connected
value: true
status: lean
lean: TopologyByExample.ManifoldProducts.connected
lean_proof: "TopologyByExample.ManifoldProducts.connected m odd |>.toPreconnectedSpace"
---
We show that each $M(P)$ is path connected and that its fundamental
group agrees with that of $|P|$.

*The initial complexes.* The three complexes
[$|I|$](../../../spaces/poincare-homology-sphere-minus-open-ball/acyclic.md),
[$|W|$](../../../spaces/wedge-two-acyclic-icosahedral-complexes/acyclic.md)
and [$|H|$](../../../spaces/higman-order-complex/acyclic.md) are acyclic,
in particular nonempty and path connected. The two summands of $|C|$
are a circle and a two-sphere meeting in a vertex. Indeed each chain
in an ordinal sum of pairs takes at most one point from each pair,
giving the boundary complex of a square or an octahedron. The order
complex of $C\times I$ [triangulates the product](../../torsion-prisms/index.md)
of the two realisations.

In the [list of triangles defining $D$](../index.md), every pair
of vertices is in exactly two triangles. The link of each vertex
is therefore a simple graph on the other five vertices with every
degree two, necessarily a five-cycle. The complex is a connected
closed surface with Euler characteristic $6-15+10=1$. By the
classification of closed surfaces it is $R$. Thus $|D|$ is the
suspension of $R$, the union of the two cones on its barycentric
subdivision. All the initial complexes are nonempty and path connected.

*Paths to a section.* Project a [pair](../index.md) $(A,B)$ to $A$.
The target order of nonempty faces of $K$ realises to the barycentric
subdivision of $|P|$. Fix an unused vertex $g$. Every set of at most
three vertices belongs to $K^*$, since its complement contains at
least one of the four or more unused vertices and hence is a nonface
of $K$. Thus $A\mapsto(A,\{g\})$ is a section.

Choose $i\in B$. At fixed first coordinate $A$, the successive second
coordinates
$$
B\supseteq\{i\}\subseteq\{i,g\}\supseteq\{g\}
$$
give an edge path from $(A,B)$ to the section. Repeated vertices
give constant steps. Each simplex joins all its points to its
vertices, so $M(P)$ is nonempty and path connected.

*Loops.* The homotopy class of this path relative to its endpoints
is independent of $i$. For $i,j\in B$ use the intermediate path with
second coordinates
$$
B\supseteq\{i,j\}\subseteq\{i,j,g\}\supseteq\{g\}.
$$
It dominates both paths term by term. For each step, the four
vertices of the comparison form a square of order relations.
Triangulating along the diagonal from the least to the greatest
vertex gives a homotopy across this square.

For an edge between comparable pairs, choose the same $i$ at both
ends from the smaller second face. The same squares now deform the
edge to the edge in the section, moving its endpoints along the
chosen paths. Independence of the choices allows these deformations
to be combined along any edge loop. Indeed successive endpoint paths
cancel up to homotopy. At a basepoint on the section the endpoint
path is constant. Every loop based at this vertex is homotopic
relative to it to an edge loop by simplicial approximation after
subdivision. The section therefore induces a surjection
on fundamental groups, and the projection is a left inverse. Thus
$\pi_1 M(P)\cong\pi_1|P|$.

*The products.* Both spheres and the
[projective plane](../../../spaces/real-projective-plane/path-connected.md)
are nonempty and path connected. Hence
[the products are path connected](../../../theorems/product-path-connected.md),
so they cannot split into two disjoint nonempty open sets.
$\blacksquare$
