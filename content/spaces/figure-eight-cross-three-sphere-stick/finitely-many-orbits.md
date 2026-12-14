---
value: true
status: lean
lean: TopologyByExample.GraphManifoldSticks.ThreeSphere.orbits
---
Write $v = (v_1, v_2)$ with $v_1$ in the figure-eight $G$ and $v_2 \in S^3$. A
homeomorphism $\alpha$ of $G$ fixing $v_1$ and a homeomorphism $\beta$ of $S^3$
fixing $v_2$ give the homeomorphism $\alpha \times \beta$ of $X$ fixing $v$, which
extends by the identity on the attached interval to a homeomorphism of the whole
space. It therefore suffices to find finitely many orbits of such homeomorphisms
of $G$ and of $S^3$.

In $G$, subdivide the edges at $v_1$ if it is not already a vertex, giving a
finite graph with $v_1$ among its vertices. Each homeomorphism of the closed unit
interval fixing $0$ and $1$, applied to one edge and the identity elsewhere, is a
homeomorphism of $G$ fixing every vertex, and these move any interior point of an
edge to any other. So the homeomorphisms of $G$ fixing $v_1$ have finitely many
orbits: the vertices and the open edges. In $S^3$, the complement of $v_2$ is a
connected manifold, and homeomorphisms supported in small coordinate balls
missing $v_2$ move any of its points to any other along a chain of overlapping
balls; so the homeomorphisms of $S^3$ fixing $v_2$ have the two orbits $\{v_2\}$
and $S^3 \setminus \{v_2\}$. The products of an orbit in $G$ and an orbit in $S^3$
are therefore finitely many sets, each contained in one orbit of the whole space.

The remaining points form the attached interval with $0$ removed. Every
homeomorphism of $I$ fixing $0$ and $1$, extended by the identity on $X$, is a
homeomorphism of the space, so the points of $(0,1)$ form at most one orbit,
and the free end $1$ is one more. Hence the space has finitely many orbits.
$\blacksquare$
