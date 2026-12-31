---
name: Fixed-point-free homeomorphisms of homogeneous triangulated spaces
kind: general
concerns: {properties: [connected, homogeneous, euler-characteristic-zero, cw-complex, homeomorphism-fixed-point-property]}
status: lean
lean: TopologyByExample.PL.FinitelyTriangulable.not_homeomorphismFixedPointProperty_of_homogeneous
---
## Statement

A [connected](../properties/connected.md)
[homogeneous](../properties/homogeneous.md) space with a
[finite triangulation](../glossary/simplicial-complex.md) and
[Euler characteristic zero](../properties/euler-characteristic-zero.md)
admits a homeomorphism without fixed points.

## Proof

The finitely many closed simplices are compact balls covering the
space. Their relative interiors give a [CW structure](../properties/cw-complex.md),
since each boundary is a union of proper faces and the realisation
has the weak topology. If [every homeomorphism had a fixed point](../properties/homeomorphism-fixed-point-property.md),
the identity would give a point and
[homogeneity would force three-dimensional charts](cw-homogeneous-homeomorphisms-three.md).
But the [isotopy for triangulated three-manifolds](triangulated-three-manifold-motion.md)
ends at a fixed-point-free homeomorphism. $\blacksquare$

More generally, [a compact homogeneous CW-complex with vanishing
Euler characteristic admits a fixed-point-free homeomorphism](cw-compact-homogeneous-euler-zero-no-homeomorphism-fixed-point-property.md).
One can dispense with both connectedness and the triangulation.
