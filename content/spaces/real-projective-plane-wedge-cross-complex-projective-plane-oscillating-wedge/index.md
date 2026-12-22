---
name: Product of the wedge of two real projective planes and the complex projective plane with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveWedgeGadgets.RWPOsc
  module: TopologyByExample.Spaces.ProjectiveWedgeGadgets
forms:
  subject: the product of the wedge of two real projective planes and the complex projective plane with an oscillating mapping cylinder
---
## Definition

Let $W = \mathbb{RP}^2 \vee \mathbb{RP}^2$ be the wedge of two copies of the [real projective plane](../real-projective-plane/index.md) joined at a point, a compact CW-complex in which the common point is a vertex. Let $Y = W \times \mathbb{CP}^2$ be its product with the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting space the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the space onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), but the space has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
