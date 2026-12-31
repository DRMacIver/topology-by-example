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

The identity has a fixed point, so $X$ is nonempty.
By [homogeneity](cw-compact-homogeneous-implies-manifold.md)
it is a manifold without boundary. The
[dimension restriction](cw-manifold-fixed-point-dimension.md)
forces the dimension to be three. Now
[vanishing first homology excludes torsion in every degree](closed-three-manifold-torsion-free.md).
$\blacksquare$

In fact the fixed-point hypothesis is impossible. A compact
homogeneous CW-complex with Euler characteristic zero
[admits a fixed-point-free homeomorphism](cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md)
regardless of its first homology.
