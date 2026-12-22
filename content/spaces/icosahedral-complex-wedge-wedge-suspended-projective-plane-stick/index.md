---
name: The wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.SuspendedWedgeGadgets.BStick
  module: TopologyByExample.Spaces.SuspendedWedgeGadgets
forms:
  subject: the wedge of two acyclic binary icosahedral 2-complexes and the suspended projective plane with an attached arc
---
## Definition

Let $K \vee K$ be the [wedge of two acyclic binary icosahedral 2-complexes](../wedge-two-acyclic-icosahedral-complexes/index.md), the geometric realisation of the order complex of a finite partial order, and let $B = (K \vee K) \vee \Sigma\mathbb{RP}^2$ be its wedge with the [suspended projective plane](../suspended-projective-plane/index.md), formed by identifying a vertex of $K \vee K$ with a cone point of the suspension. Attach the closed unit interval to $B$ by identifying $0$ with the joining point. Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $B$. Every continuous self-map [has a fixed point](fixed-point-property.md), and there are [finitely many homeomorphism orbits](finitely-many-orbits.md).
