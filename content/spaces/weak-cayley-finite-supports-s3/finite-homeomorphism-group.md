---
value: false
status: lean
lean: TopologyByExample.Cayley.homeo_infinite
lean_proof: >-
  TopologyByExample.Cayley.homeo_infinite
    (TopologyByExample.Cayley.FiniteSupports × TopologyByExample.Cayley.Triangle) 0 ℕ true
---
Each full edge is an embedded copy of $K$ by compactness. Removing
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

Homeomorphisms therefore permute the components off the vertices,
which are the open edges. Their closures recover the full edges.
Rigidity of $K$ forces preservation of square coordinates, hence of
direction and label. The image of $1_G$ must be an ordinary source $g$.
The arrows out of $1_G$ then force the action $T_g$ on the vertices.
The source and label determine each edge, so this determines the
whole map. Conversely each translation and its inverse restrict
to homeomorphisms from each edge to its image edge. The weak topology
therefore makes all these translations homeomorphisms. There are
infinitely many of them. $\blacksquare$
