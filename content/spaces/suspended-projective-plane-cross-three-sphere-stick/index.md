---
name: The product of the suspended projective plane and the three-sphere with an attached arc
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.HSpaceTransferGadgets.SP3Stick
  module: TopologyByExample.Spaces.HSpaceTransferGadgets
forms:
  subject: the product of the suspended projective plane and the three-sphere with an attached arc
---
## Definition

Let $Y = \Sigma\mathbb{RP}^2 \times S^3$ be the product of the [suspended projective plane](../suspended-projective-plane/index.md) and the [three-sphere](../three-sphere/index.md). Choose a vertex in a finite CW structure on $Y$ and attach the closed unit interval by identifying $0$ with it.

## Description

Contracting the arc to its attaching point is a deformation retraction onto $Y$. Every homeomorphism [fixes the attaching point](homeomorphism-fixed-point-property.md), and there are [finitely many homeomorphism orbits](finitely-many-orbits.md).
