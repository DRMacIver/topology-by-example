---
name: Four-square wedge with two real projective planes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.Projective.nonempty}
lean:
  type: TopologyByExample.CWFrame.Projective.Space
  module: TopologyByExample.Spaces.CWFrameProjective
forms:
  subject: the four-square wedge with two real projective planes
---
## Definition

Let $X$ be the [wedge of the four-square complex with four suspended complex projective planes](../four-square-suspension-wedge/index.md).
Take its disjoint union with two copies of the [real projective plane](../real-projective-plane/index.md).
Identify the common vertex of $X$ with a vertex in each plane.
Give the wedge the quotient topology and call the common vertex $p$.

## Description

The two real projective planes give an [infinite fundamental group](finite-fundamental-group.md)
[with torsion](torsion-free-fundamental-group.md). Their addition preserves the
[fixed-point property](fixed-point-property.md) and leaves the
[Euler characteristic equal to zero](euler-characteristic-zero.md).
