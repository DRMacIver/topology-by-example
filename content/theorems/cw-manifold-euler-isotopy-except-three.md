---
name: The Euler obstruction to an isotopy in dimensions other than three
kind: general
concerns: {properties: [cw-complex, compact, connected, topological-manifold, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_iff_eulerCharacteristicZero_of_ne_three
---
## Statement

Let $X$ be a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md) [CW-complex](../properties/cw-complex.md)
locally homeomorphic to $\mathbb R^d$, with $d\ne3$.
The identity of $X$ is isotopic to a homeomorphism without fixed
points if and only if $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

An isotopy is in particular a homotopy, so the
[obstruction for continuous maps](cw-manifold-euler-motion.md)
gives necessity in every dimension.

For sufficiency, dimension zero is vacuous. A connected nonempty
discrete space consists of one point and has Euler characteristic
one. In dimension one the space is a
[circle](compact-connected-one-manifold-characterisation.md).
Indeed a compact CW-complex is
[metrizable](cw-complex-compact-implies-metrizable.md), hence
second-countable. On the circle, multiplication by a point moving
along a path from $1$ to $-1$ gives an isotopy from the identity
to the antipodal map.

In dimension two use the
[isotopy theorem for surfaces](cw-surface-euler-isotopy.md).
In dimensions at least four use the
[isotopy theorem by cancellation](cw-manifold-euler-isotopy-from-dimension-four.md).
$\blacksquare$

In dimension three a [triangulation](closed-three-manifold-triangulation.md)
allows a different construction, giving the
[same criterion in every dimension](cw-topological-manifold-euler-isotopy.md).
