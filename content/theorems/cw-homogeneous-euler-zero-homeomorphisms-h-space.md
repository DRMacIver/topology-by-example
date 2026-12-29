---
name: Multiplication on a simply connected homogeneous complex with homeomorphism fixed points
kind: implication
hypotheses: [cw-complex, compact, homogeneous, euler-characteristic-zero, homeomorphism-fixed-point-property, simply-connected]
conclusion: h-space
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_hfpp_eulerZero_simplyConnected_hSpace
---
## Statement

Let $X$ be a [compact](../properties/compact.md)
[homogeneous](../properties/homogeneous.md) [simply connected](../properties/simply-connected.md)
[CW-complex](../properties/cw-complex.md) with
[Euler characteristic zero](../properties/euler-characteristic-zero.md).
If every [homeomorphism of $X$ has a fixed point](../properties/homeomorphism-fixed-point-property.md),
then $X$ admits an [H-space structure](../properties/h-space.md).

## Proof

By [homogeneity](cw-compact-homogeneous-implies-manifold.md),
$X$ is a manifold without boundary. Simple connectivity gives
[trivial first homology](simply-connected-implies-trivial-first-homology.md)
and thus the [dimension restriction](cw-manifold-fixed-point-dimension.md)
forces dimension three. Apply the
[multiplication theorem for simply connected closed three-manifolds](closed-three-manifold-h-space.md).
$\blacksquare$

In fact the fixed-point hypothesis is impossible. Even without simple
connectivity, the other hypotheses already give a
[fixed-point-free homeomorphism](cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md).
