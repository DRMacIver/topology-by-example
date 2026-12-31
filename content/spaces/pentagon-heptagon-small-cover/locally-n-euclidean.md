---
value: true
status: lean
lean: TopologyByExample.PolygonCover.manifold
lean_proof: "TopologyByExample.LocalModels.dimension TopologyByExample.PolygonCover.manifold"
---
Use the [chart criterion for cubical quotients](../../theorems/cubical-graph-manifold.md).
The group satisfies the [clique condition](cw-complex.md).
It remains to identify the space of nonnegative coordinates
supported on cliques.

Start with the four opposite pairs $(0,2),(1,3),(5,7),(6,8)$
and join each pair completely to the others. The two entries in
a pair give the positive and negative parts of a real coordinate,
so this space is $\mathbb R^4$. Subdivide the edges $(3,0)$,
$(8,5)$, $(9,5)$ and $(10,5)$ successively, inserting vertices
$4,9,10,11$ respectively. At each step also join the new vertex
to the common neighbours of the endpoints. This gives $\Gamma$,
and the [coordinate change for subdivision](../rationally-acyclic-small-cover/topological-manifold.md)
preserves the homeomorphism type at every step. Thus $X$ has
four-dimensional Euclidean charts. $\blacksquare$
