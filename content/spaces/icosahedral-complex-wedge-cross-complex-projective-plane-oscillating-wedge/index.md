---
name: The product of the wedge of two acyclic binary icosahedral 2-complexes and the complex projective plane with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AcyclicProductGadgets.WPOsc
  module: TopologyByExample.Spaces.AcyclicProductGadgets
forms:
  subject: the product of the wedge of two acyclic binary icosahedral 2-complexes and the complex projective plane with an oscillating mapping cylinder
---
## Definition

Let $K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = (K \vee K) \times \mathbb{CP}^2$ be its product with the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$. Identify this vertex with the left endpoint of the base of the [oscillating mapping cylinder](../oscillating-cylinder/index.md) and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval to its left endpoint. This gives a strong deformation retraction of the wedge onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), but the wedge has [infinitely many homeomorphism orbits](finitely-many-orbits.md).
