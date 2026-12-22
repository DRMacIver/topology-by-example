---
name: Recognising finite graphs by bounding the number of independent circles
kind: general
concerns: {properties: [nondegenerate, connected, locally-path-connected, has-cut-point, weak-hausdorff, dim-at-most-one, unique-sequential-limits, has-countable-dispersion-set, finitely-generated-fundamental-group, finitely-generated-homology, euler-characteristic-zero, abelian-fundamental-group]}
status: lean
lean: TopologyByExample.GraphRecognition.graph_of_alternatives
---
## Statement

Let $X$ be a nondegenerate, connected, locally path connected space
without [cut points](../properties/has-cut-point.md). Suppose either that
$X$ is [weak Hausdorff](../properties/weak-hausdorff.md) of
[dimension at most one](../properties/dim-at-most-one.md), or that it has
[unique sequential limits](../properties/unique-sequential-limits.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).

Then $X$ is homeomorphic to a finite graph if any one of the following holds.

* Its [fundamental group is finitely generated](../properties/finitely-generated-fundamental-group.md).
* Its [total homology is finitely generated](../properties/finitely-generated-homology.md).
* Its [Euler characteristic vanishes](../properties/euler-characteristic-zero.md).
* Its [fundamental group is abelian](../properties/abelian-fundamental-group.md).

## Proof

The space is [path connected](connected-locally-path-connected-implies-path-connected.md).
Start with an injective path between two distinct points. As long as the
finite union of paths constructed so far misses some point, we can
[enlarge it](finite-graph-arc-extension.md). Each enlargement gives a
continuous injection of the circle whose image contains a point missed
by all the preceding circles.

In reverse order these circles have [linearly independent homology
classes](curve-marked-circles-homology.md). In the first two cases $H_1(X;\mathbb Z)$ is
finitely generated, since in the first case it is the abelianisation
of the fundamental group. In the third case $H_1(X;\mathbb Q)$ is
finite dimensional. Thus the number of enlargements is bounded in
each case. In the last case [any two circle images coincide](curve-commuting-circles.md),
so even a second enlargement is impossible.

We now have a finite family of injective paths covering $X$, meeting
only at common endpoints. It remains to recover the topology. To separate
two points, subdivide the paths so that both are vertices and delete
the midpoint of every edge. The remaining space is open since $X$ is
$T_1$. Each half of each edge belongs to the vertex at its end. A path
avoiding the midpoints has closed inverse image of every such half, by
the compact factorisation used in the [enlargement argument](finite-graph-arc-extension.md)
applied to the closed half-edge. Grouping these inverse images by vertex
gives a finite disjoint closed cover of the parameter interval. Hence a
path can meet only one group. The two vertices lie in distinct path
components, which are open by local path connectedness.

Thus $X$ is Hausdorff. Gluing finitely many intervals according to their
common endpoints gives a continuous bijection from a compact graph to
$X$, hence a homeomorphism. $\blacksquare$
