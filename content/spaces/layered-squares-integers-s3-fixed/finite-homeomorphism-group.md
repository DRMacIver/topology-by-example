---
value: false
status: lean
lean: TopologyByExample.LayeredSquares.infinite
lean_proof: >-
  TopologyByExample.LayeredSquares.infinite
    (TopologyByExample.Cayley.Cyclic × TopologyByExample.Cayley.Triangle) 1
---
The homeomorphisms are precisely the independent left translations
of all the copies of $G$, extended over the edges by preserving
square coordinates.

*Recovering the vertices.* Each full edge is an embedded copy of $K$
by compactness and the [Hausdorff property](metrizable.md). Removing
its endpoints leaves an open set, distinguished by its positive edge
entry. This set is connected and dense in the edge. Indeed the part
of the base square with positive first coordinate contains every tree
root. Together with the attached trees it gives a connected dense
subset missing both endpoints.

Only vertices lack compact neighbourhoods. At a vertex a compact
neighbourhood would contain a smaller open neighbourhood whose closure
lies in it and misses all other vertices, by the vertex coordinate.
Its frontier would be compact, would contain no vertex and would meet
every incident edge by connectedness. The disjoint open edges could
not cover this frontier with finitely many members.

*Recovering the labels.* Homeomorphisms therefore permute the components off the vertices,
which are the open edges. Their closures recover the full edges.
Rigidity of $K$ forces preservation of square coordinates, hence of
the roles of the two endpoints and the label. In particular, the first entry of each
outgoing label forces every vertex to remain in its layer.

*Determining the group.* Write $p_i$ for the permutation of the
copy of $G$ in layer $i$. Comparing the edge from $(i,1)$ to
$(i,g)$ for $g\ne 1$ with its image gives
$p_i(1)^{-1}p_i(g)=g$. Thus $p_i$ is left translation by $p_i(1)$.
The singleton layer is fixed.
Each edge is determined by its endpoints. Conversely any sequence of
left translations gives a label-preserving permutation of the vertices
and edges. Permuting the uniform coordinates accordingly and leaving
the Hilbert cube coordinate unchanged gives a homeomorphism. These
homeomorphisms form the infinite group $G^{\mathbb N}$. $\blacksquare$
