---
name: Homogeneous CW-complexes of Euler characteristic zero fail the fixed-point property
kind: implication
hypotheses: [cw-complex, homogeneous, euler-characteristic-zero]
conclusion: ~fixed-point-property
status: lean
lean: TopologyByExample.CWComplexes.cw_homogeneous_eulerCharacteristicZero_not_fixedPointProperty
---
## Statement

Every [homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md) of
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
admits a continuous self-map without a fixed point.

## Proof

Suppose that $X$ has the [fixed-point property](../properties/fixed-point-property.md).
Applying it to the identity shows that $X$ is nonempty. It is
[connected](fixed-point-property-implies-connected.md) and, by homogeneity
and the CW hypothesis, [compact](cw-homogeneous-fixed-point-compact.md).
Thus $X$ is a [topological manifold without boundary](cw-compact-homogeneous-implies-manifold.md).
Since $\chi(X)=0$, the identity
[deforms to a fixed-point-free map](cw-manifold-euler-motion.md), a
contradiction. $\blacksquare$
