---
name: The wedge of two real projective planes with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ProjectiveWedgeGadgets.RWStick
  module: TopologyByExample.Spaces.ProjectiveWedgeStick
forms:
  subject: the wedge of two real projective planes with an attached arc
---
## Definition

Let $W = \mathbb{RP}^2 \vee \mathbb{RP}^2$ be the wedge of two copies of the [real projective plane](../real-projective-plane/index.md) joined at a point, a compact CW-complex in which the common point is a vertex. Attach the closed unit interval to $W$ by identifying $0$ with the joining point.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $W$. Every continuous self-map [has a fixed point](fixed-point-property.md), and there are [finitely many homeomorphism orbits](finitely-many-orbits.md).
