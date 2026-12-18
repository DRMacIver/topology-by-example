---
name: "Recognising local real coordinates by first homology"
kind: general
concerns: {properties: [homogeneous, dim-at-most-one, locally-one-euclidean, finitely-generated-homology]}
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_finite_first_homology
---
## Statement

Let $X$ be a nondegenerate connected locally path connected normal
Hausdorff space. Suppose it is second countable, Baire,
[homogeneous](../properties/homogeneous.md) and of covering dimension
at most one. If $H_1(X;R)$ is finitely generated over some nonzero
commutative ring $R$, then $X$ is
[locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

By the [small circles obstruction](dimension-one-small-circles-first-homology.md),
there is a nonempty open subset containing no circle. Choose a nonempty
connected open neighbourhood $V$ inside it. This neighbourhood has more
than one point, since $X$ has no isolated points. By the
[existence of a circle in the absence of cut points](no-cut-point-contains-circle.md),
$V$ has a cut point. This [local cut point](homogeneous-local-cut-charts.md)
gives real coordinates everywhere by homogeneity. $\blacksquare$
