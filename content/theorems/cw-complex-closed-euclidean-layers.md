---
name: Closed sums of compact Euclidean subspaces covering a CW-complex
kind: general
concerns:
  properties: [cw-complex, discrete, compact, embeddable-in-euclidean-space]
status: lean
lean: TopologyByExample.CWComplexes.closed_layer_cover
---
## Statement

Every [CW-complex](../properties/cw-complex.md) is a countable union
of closed subspaces, each homeomorphic to a product $I\times K$ with
$I$ discrete and $K$ a compact subspace of a finite-dimensional Euclidean
space.

## Proof

Fix a dimension $n$ and a compact subset $K$ of the open unit $n$-ball.
Write $I$ for the discrete set of $n$-cells, with characteristic maps
$\varphi_i$. The map
$$
I\times K\longrightarrow X,\qquad (i,x)\longmapsto\varphi_i(x)
$$
is continuous. It is injective since the open cells are disjoint and
each characteristic map embeds the open ball.

For a closed set in $I\times K$, its image meets each open cell in a
compact set, since each slice is closed in $K$. A closed cell meets only
finitely many open cells. Its intersection with the image is therefore
closed, as compact subsets of $X$ are closed. The weak topology now
shows that the map is closed. Its image is the required closed copy
of $I\times K$.

Exhaust each open ball by countably many compact sets and take all
dimensions $n$. The resulting images cover every open cell. $\blacksquare$
