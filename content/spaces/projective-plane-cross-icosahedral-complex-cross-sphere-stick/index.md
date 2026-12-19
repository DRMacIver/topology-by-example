---
name: The product of the projective plane, the acyclic binary icosahedral 2-complex and the sphere with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspensionSpheres.PK2Stick
  module: TopologyByExample.Spaces.SuspensionSphereGadgets
forms:
  subject: the product of the projective plane, the acyclic binary icosahedral 2-complex and the sphere with an attached arc
---
## Definition

Let $K$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, and let $Y = \mathbb{RP}^2 \times K \times S^2$ be its product with the [real projective plane](../real-projective-plane/index.md) and the [sphere](../sphere/index.md). Choose a vertex in a finite CW structure on $Y$ and attach the closed unit interval by identifying $0$ with it. Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every homeomorphism [fixes the attaching point](homeomorphism-fixed-point-property.md), and there are [finitely many homeomorphism orbits](finitely-many-orbits.md).
