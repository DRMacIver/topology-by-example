---
name: The product of the wedge of two acyclic binary icosahedral 2-complexes and the complex projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.AcyclicProductGadgets.WPStick
  module: TopologyByExample.Spaces.AcyclicProductGadgets
forms:
  subject: the product of the wedge of two acyclic binary icosahedral 2-complexes and the complex projective plane with an attached arc
---
## Definition

Let $B = K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = B \times \mathbb{CP}^2$ be its product with the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$ and identify it with $0$ in the [closed unit interval](../unit-interval/index.md). Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), there are [finitely many homeomorphism orbits](finitely-many-orbits.md), and the space is [not homogeneous](homogeneous.md).
