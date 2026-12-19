---
name: The product of the projective plane, the acyclic binary icosahedral 2-complex and the three-sphere with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspensionSpheres.PK3Osc
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the product of the projective plane, the acyclic binary icosahedral 2-complex and the three-sphere with an oscillating mapping cylinder
---
## Definition

Let $K$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = \mathbb{RP}^2 \times K \times S^3$ be its product with the [real projective plane](../real-projective-plane/index.md) and the [three-sphere](../three-sphere/index.md). Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the wedge onto $Y$. The wedge has [infinitely many homeomorphism orbits](finitely-many-orbits.md), and every homeomorphism [fixes the common vertex](homeomorphism-fixed-point-property.md).
