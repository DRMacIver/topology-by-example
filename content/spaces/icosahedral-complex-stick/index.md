---
name: Acyclic binary icosahedral 2-complex with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.IcosahedralSpheres.KStick
  module: TopologyByExample.Spaces.IcosahedralSphereGadgets
forms:
  subject: the acyclic binary icosahedral 2-complex with an attached arc
---
## Definition

Let $B$ be the [acyclic binary icosahedral 2-complex](../poincare-homology-sphere-minus-open-ball/index.md), the geometric realisation of the order complex of a finite partial order, triangulated by the chains of the order. Attach the closed unit interval by identifying $0$ with a vertex of this triangulation.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $B$. The space has [finitely many homeomorphism orbits](finitely-many-orbits.md) and every continuous self-map [has a fixed point](fixed-point-property.md).
