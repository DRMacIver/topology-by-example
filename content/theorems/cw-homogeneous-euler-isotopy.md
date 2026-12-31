---
name: Isotopies of compact connected homogeneous CW-complexes
kind: general
concerns: {properties: [cw-complex, compact, connected, homogeneous, homeomorphism-fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.FixedPointIndex.isotopy_iff_eulerCharacteristicZero_of_homogeneous
---
## Statement

On a nonempty [compact](../properties/compact.md)
[connected](../properties/connected.md)
[homogeneous](../properties/homogeneous.md)
[CW-complex](../properties/cw-complex.md), the identity is isotopic
to a fixed-point-free homeomorphism if and only if the
[Euler characteristic vanishes](../properties/euler-characteristic-zero.md).

## Proof

A compact homogeneous CW-complex is a
[topological manifold without boundary](cw-compact-homogeneous-implies-manifold.md).
The [Euler criterion for isotopies](cw-topological-manifold-euler-isotopy.md)
therefore applies. $\blacksquare$
