---
name: Local real coordinates from finite generation of homology
kind: implication
hypotheses: [t2, normal, second-countable, baire, nondegenerate, connected, locally-path-connected, homogeneous, dim-at-most-one, finitely-generated-homology]
conclusion: locally-one-euclidean
status: lean
lean: TopologyByExample.PolishSpaces.charts_of_homogeneous_fg_homology
---
## Statement

Let $X$ be a nondegenerate connected locally path connected second-countable
normal Hausdorff Baire space of [covering dimension at most one](../properties/dim-at-most-one.md).
If $X$ is [homogeneous](../properties/homogeneous.md) and has
[finitely generated total homology](../properties/finitely-generated-homology.md),
then $X$ is [locally $1$-Euclidean](../properties/locally-one-euclidean.md).

## Proof

Since $X$ is path connected, the abelianisation of its fundamental group is
$H_1(X;\mathbb Z)$. All homomorphisms from the fundamental group to
$\mathbb Z/2$ factor through this finitely generated group, so there are only
finitely many such homomorphisms. This is the only use of finite generation
in the [fundamental group argument](homogeneous-dimension-one-fg-fundamental-one-manifold.md).
$\blacksquare$
