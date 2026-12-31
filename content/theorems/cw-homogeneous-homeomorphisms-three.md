---
name: Three-dimensional charts forced by homogeneity and fixed points
kind: general
concerns: {properties: [cw-complex, compact, connected, locally-n-euclidean, homogeneous, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.homogeneous_iff_three
---
## Statement

Suppose a [compact](../properties/compact.md)
[connected](../properties/connected.md)
[CW-complex](../properties/cw-complex.md) $X$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
and [every homeomorphism of $X$ has a fixed point](../properties/homeomorphism-fixed-point-property.md).

Then $X$ is [homogeneous](../properties/homogeneous.md) if and only
if every point has an open neighbourhood homeomorphic to an open
subset of $\mathbb R^3$.

## Proof

The identity has a fixed point, so $X$ is nonempty. If $X$ is
homogeneous, it is a
[manifold without boundary](cw-compact-homogeneous-implies-manifold.md)
of some fixed dimension $d$. If $d\ne3$, the
[Euler criterion for isotopies](cw-manifold-euler-isotopy-except-three.md)
would give a fixed-point-free homeomorphism.

Conversely, a CW-complex is Hausdorff, so three-dimensional charts
give homogeneity by the
[homogeneity theorem for connected locally Euclidean spaces](locally-n-euclidean-connected-t2-implies-homogeneous.md).
$\blacksquare$

In fact neither condition can hold. Three-dimensional charts would
give a [fixed-point-free homeomorphism](closed-three-manifold-motion.md)
by taking the endpoint of the isotopy.
