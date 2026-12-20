---
name: The product of the wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane and the complex projective plane with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspendedWedgeGadgets.BPOsc
  module: TopologyByExample.Spaces.SuspendedWedgeGadgets
forms:
  subject: the product of the wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane and the complex projective plane with an oscillating mapping cylinder
---
## Definition

Let $K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a finite partial order, and let $B = (K \vee K) \vee \Sigma\mathbb{RP}^2$ be its wedge with the [suspended projective plane](../suspended-projective-plane/index.md), formed by identifying a vertex of $K \vee K$ with a cone point of the suspension. Let $Y = B \times \mathbb{CP}^2$ be its product with the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the wedge onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), but the wedge has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
