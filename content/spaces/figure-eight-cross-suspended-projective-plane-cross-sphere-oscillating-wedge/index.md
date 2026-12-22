---
name: The product of the figure-eight, the suspended projective plane and the sphere with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspensionSpheres.ESP2Osc
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the product of the figure-eight, the suspended projective plane and the sphere with an oscillating mapping cylinder
---
## Definition

Let $Y = F_8 \times \Sigma\mathbb{RP}^2 \times S^2$ be the product of the [figure-eight](../figure-eight/index.md), the [suspended projective plane](../suspended-projective-plane/index.md) and the [sphere](../sphere/index.md). Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the wedge onto $Y$. The wedge has [infinitely many homeomorphism orbits](finitely-many-orbits.md), and every homeomorphism [fixes the common vertex](homeomorphism-fixed-point-property.md).
