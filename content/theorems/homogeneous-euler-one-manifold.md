---
name: "Local real coordinates from vanishing Euler characteristic"
kind: implication
hypotheses: [t2, normal, second-countable, baire, nondegenerate, connected, locally-path-connected, homogeneous, dim-at-most-one, euler-characteristic-zero]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_euler
---
## Statement

A nondegenerate connected locally path connected homogeneous second
countable normal Hausdorff Baire space of covering dimension at most one
with [vanishing Euler characteristic](../properties/euler-characteristic-zero.md)
is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

The first rational homology group is finite-dimensional, so
[recognition by first homology](homogeneous-finite-first-homology-one-manifold.md)
applies with $R=\mathbb Q$. $\blacksquare$
