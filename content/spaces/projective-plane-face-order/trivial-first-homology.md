---
value: false
status: lean
lean: TopologyByExample.FinitePoset.HomologyCert.Examples.projectivePlane_not_trivialFirstHomology
---
The order complex is the barycentric subdivision of the complex
of ten triangles. By McCord's theorem the map from its realisation
to the face space taking a point to the largest vertex of its support
is a weak homotopy equivalence. It therefore induces isomorphisms on
singular homology.

To compute first homology, orient each edge from its smaller to its
larger endpoint. Take the edges incident with $0$ as a spanning tree.
A cycle is determined freely by its coefficients on the other ten
edges, since each such edge completes a unique cycle with the tree.
The triangles through $0$ set $12,13,24,35,45$ equal to zero in
the resulting presentation. The five other boundaries give
$$
34=14,\qquad 23=-34,\qquad 25=15,\qquad 23=25,\qquad 14=15.
$$
In particular $2\cdot 14=0$. Sending each of the five remaining
generators to $1$ in $\mathbb Z/2$ respects every relation, so
the class of $14$ is nonzero. $\blacksquare$
