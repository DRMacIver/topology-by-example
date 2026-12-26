---
name: Connected homogeneous CW-complexes of second category are manifolds
kind: implication
hypotheses: [cw-complex, connected, homogeneous, second-category]
conclusion: topological-manifold
status: lean
lean: TopologyByExample.CWComplexes.cw_connected_homogeneous_manifold_of_secondCategory
---
## Statement

Every connected [homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md) of
[second category](../properties/second-category.md) is a
[topological manifold](../properties/topological-manifold.md)
without boundary.

## Proof

It has [Euclidean charts of a single dimension](cw-homogeneous-second-category-charts.md),
so is locally compact. It is Hausdorff, and as a connected locally
compact CW-complex it is [separable](cw-complex-connected-locally-compact-implies-separable.md)
and [metrizable](cw-connected-locally-compact-implies-completely-metrizable.md).
This gives second countability. $\blacksquare$
