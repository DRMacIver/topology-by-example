---
value: true
status: lean
lean: TopologyByExample.OddCube.odd_homogeneous
---
Start with the graph in which the only missing edges between distinct
vertices are $(0,1),(2,3),(4,5),(6,7)$. The nonnegative coordinates
supported on its cliques give $\mathbb R^4$ by taking the two vertices
of each pair as the positive and negative parts of one coordinate.
Subdivide the edges $(5,7)$ and $(1,2)$ by $8$ and $9$ respectively,
joining each new vertex also to the common neighbours of the endpoints.
The result is $\Gamma$. The
[coordinate change for an edge subdivision](../rationally-acyclic-small-cover/topological-manifold.md)
preserves this homeomorphism type.

The [clique condition](cw-complex.md) and the
[chart criterion](../../theorems/cubical-graph-manifold.md)
give four-dimensional Euclidean charts on $V$. In each chart a
homeomorphism supported in a small ball can take its centre to
any nearby point. The orbits are therefore open, so
[connectedness](connected.md) gives just one orbit. $\blacksquare$
