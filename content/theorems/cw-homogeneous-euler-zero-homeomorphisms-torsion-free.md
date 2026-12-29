---
name: Integral torsion forces a fixed-point-free homeomorphism when first homology and Euler characteristic vanish
kind: implication
hypotheses: [cw-complex, compact, connected, homogeneous, euler-characteristic-zero, homeomorphism-fixed-point-property, trivial-first-homology]
conclusion: torsion-free-homology
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_hfpp_eulerZero_trivialFirstHomology_torsionFree
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md)
[compact](../properties/compact.md) [connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) with
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
and [trivial first integral homology](../properties/trivial-first-homology.md).
If every [homeomorphism of $X$ has a fixed point](../properties/homeomorphism-fixed-point-property.md),
then $X$ has [torsion-free integral homology](../properties/torsion-free-homology.md).

## Proof

By [homogeneity](cw-compact-homogeneous-implies-manifold.md),
$X$ is a manifold without boundary. The
[dimension restriction](cw-manifold-fixed-point-dimension.md)
shows that it is three-dimensional. In particular it is nonempty
and path connected.

In degree zero the homology group is $\mathbb Z$ and in degree
one it vanishes by hypothesis. In degrees two and three use the
[coefficient argument in the top two degrees](manifold-one-below-top.md).
All higher integral groups vanish by
[vanishing above the dimension](manifold-homology-dimension.md)
and the [field test](homology-vanishing-field-test.md). $\blacksquare$
