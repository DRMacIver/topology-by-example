---
name: The product of the acyclic binary icosahedral 2-complex, the suspended projective plane and the complex projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RationalProductGadgets.KSPPStick
  module: TopologyByExample.Spaces.RationalProductGadgets
forms:
  subject: the product of the acyclic binary icosahedral 2-complex, the suspended projective plane and the complex projective plane with an attached arc
---
## Definition

Let $K$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order. Let $B = K \times \Sigma\mathbb{RP}^2$ be its product with the [suspended projective plane](../suspended-projective-plane/index.md), and let $Y = B \times \mathbb{CP}^2$ be the product of $B$ and the [complex projective plane](../complex-projective-plane/index.md). Choose a vertex in a finite CW structure on $Y$ and identify it with $0$ in the [closed unit interval](../unit-interval/index.md). Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every continuous self-map [has a fixed point](fixed-point-property.md), there are [finitely many homeomorphism orbits](finitely-many-orbits.md), and the space is [not homogeneous](homogeneous.md).
