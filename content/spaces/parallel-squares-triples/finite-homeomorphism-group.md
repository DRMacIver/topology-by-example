---
value: false
status: lean
lean: TopologyByExample.ParallelSquares.infinite
lean_proof: >-
  TopologyByExample.ParallelSquares.infinite
    TopologyByExample.ParallelSquares.oneWay 3 false
---
Homeomorphisms can be read off from the labelled graph.

*Recognising the vertices.* Each full edge is an embedded copy of $K$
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

*Recognising the labels.* Homeomorphisms therefore permute the components off the vertices,
which are the open edges. Their closures recover the full edges.
Rigidity of $K$ forces preservation of square coordinates, hence of
the label and the roles of the endpoints as source and target.
Conversely, any permutations of vertices
and edges preserving sources, targets and labels give a homeomorphism
by keeping the square coordinates unchanged. These permutations
act on the uniform coordinates by isometries, leaving the Hilbert
cube coordinate unchanged.

In particular one can interchange two copies at a single label and
direction while fixing all other edges. There are infinitely many
labels. $\blacksquare$
