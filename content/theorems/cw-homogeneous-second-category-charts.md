---
name: Homogeneous CW-complexes of second category have Euclidean charts
kind: implication
hypotheses: [cw-complex, homogeneous, second-category]
conclusion: locally-n-euclidean
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_charts_of_secondCategory
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md) of
[second category](../properties/second-category.md) is
[locally Euclidean of a fixed dimension](../properties/locally-n-euclidean.md).

## Proof

A closed skeleton has nonempty interior. Choose an open cell of
maximum dimension $n$ among the cells meeting this interior.
Their intersection is open in the complex and in the cell. The
cell is homeomorphic to $\mathbb R^n$, so this gives a chart
about some point. By homogeneity one can transport the same
chart to any point. $\blacksquare$
