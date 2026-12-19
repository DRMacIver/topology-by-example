---
name: The product of the circle, the suspended projective plane and the sphere with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HSpaceTransferGadgets.CSP2Stick
  module: TopologyByExample.Spaces.HSpaceTransferGadgets
forms:
  subject: the product of the circle, the suspended projective plane and the sphere with an attached arc
---
## Definition

Let $Y = S^1 \times \Sigma\mathbb{RP}^2 \times S^2$ be the product of the
[circle](../circle/index.md), the [suspended projective
plane](../suspended-projective-plane/index.md) and the [sphere](../sphere/index.md). Choose a
vertex in a finite CW structure on $Y$ and attach the closed unit interval by identifying $0$ with
it. Give the union the quotient topology.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every
homeomorphism [fixes the attaching point](homeomorphism-fixed-point-property.md), and there are
[finitely many homeomorphism orbits](finitely-many-orbits.md).
