---
name: The product of the acyclic binary icosahedral 2-complex and the three-sphere with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IcosahedralSpheres.KS3Stick
  module: TopologyByExample.Spaces.IcosahedralSphereGadgets
forms:
  subject: the product of the acyclic binary icosahedral 2-complex and the three-sphere with an attached arc
---
## Definition

Let $B$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = B \times S^3$ be its product with the [three-sphere](../three-sphere/index.md). Choose a vertex in a finite CW structure on $Y$ and identify it with $0$ in the [closed unit interval](../unit-interval/index.md). Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every homeomorphism [fixes the attaching point](homeomorphism-fixed-point-property.md), and there are [finitely many homeomorphism orbits](finitely-many-orbits.md).
