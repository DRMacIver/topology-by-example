---
name: Prism over the wedge of two real projective planes with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveWedgeGadgets.RWPrismOsc
  module: TopologyByExample.Spaces.ProjectiveWedgeGadgets
forms:
  subject: the prism over the wedge of two real projective planes with an oscillating mapping cylinder
---
## Definition

Let $W = \mathbb{RP}^2 \vee \mathbb{RP}^2$ be the wedge of two copies of the [real projective plane](../real-projective-plane/index.md) joined at a point, a compact CW-complex in which the common point is a vertex. Let $Y = [0,1] \times W$ be the prism over it. Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting space the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the space onto the prism, which deformation retracts onto $W$. The space has [infinitely many homeomorphism orbits](finitely-many-orbits.md), every homeomorphism [fixes the cylinder’s attaching point](homeomorphism-fixed-point-property.md), and every continuous self-map [has a fixed point](fixed-point-property.md).
