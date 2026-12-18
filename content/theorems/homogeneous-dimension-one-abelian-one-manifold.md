---
name: Local real coordinates from an abelian fundamental group
kind: implication
hypotheses: [t2, normal, second-countable, baire, nondegenerate, connected, locally-path-connected, homogeneous, dim-at-most-one, abelian-fundamental-group]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_abelian
---
## Statement

Let $X$ be a nondegenerate connected locally path connected second-countable
normal Hausdorff Baire space of
[covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [homogeneous](../properties/homogeneous.md) and has
[abelian fundamental group](../properties/abelian-fundamental-group.md),
then $X$ is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

Choose disjoint nonempty connected open sets $U$ and $V$. Neither is a
singleton, since $X$ is connected and Hausdorff. If neither had a cut point,
each would [contain a simple closed curve](no-cut-point-contains-circle.md),
contrary to the [intersection theorem](dimension-one-abelian-circles-intersect.md).
Thus some point disconnects a connected open neighbourhood of itself.
Homogeneity gives this property at every point.

The countable arc cover argument in the
[local coordinate theorem for dispersion sets](homogeneous-dispersion-one-manifold.md)
now applies. Choose arcs between pairs from a countable dense set in the path
components of basic open sets. Every local cut point lies on one of these
arcs. Baire category gives an arc with nonempty interior, and homogeneity
transports a real chart to every point. $\blacksquare$
