---
name: Cylinder on the product of the wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane and the three-sphere
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.SuspendedWedgeGadgets.BS3Cyl.nonempty}
lean:
  type: TopologyByExample.SuspendedWedgeGadgets.BS3Cyl
  module: TopologyByExample.Spaces.SuspendedWedgeGadgets
forms:
  subject: cylinder on the product of the wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane and the three-sphere
---
## Definition

Let $K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a finite partial order, and let $B = (K \vee K) \vee \Sigma\mathbb{RP}^2$ be its wedge with the [suspended projective plane](../suspended-projective-plane/index.md), formed by identifying a vertex of $K \vee K$ with a cone point of the suspension. Let $Y = B \times S^3$ be its product with the [three-sphere](../three-sphere/index.md), and take the product $Y \times [0,1]$ with the [closed unit interval](../unit-interval/index.md).

## Description

Sliding the interval coordinate to zero gives a deformation retraction onto $Y$. The cylinder has [finitely many homeomorphism orbits](finitely-many-orbits.md) but is [not homogeneous](homogeneous.md).
