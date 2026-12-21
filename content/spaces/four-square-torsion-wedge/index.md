---
name: Wedge of the four-square complex with five suspended projective planes
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.Torsion.nonempty}
lean:
  type: TopologyByExample.CWFrame.Torsion.Space
  module: TopologyByExample.Spaces.CWFrameTorsion
forms:
  subject: the wedge of the four-square complex with five suspended projective planes
---
## Definition

Let $X$ be the [wedge of the four-square complex with four suspended complex projective planes](../four-square-suspension-wedge/index.md)
and let $Y$ be the [suspension of the real projective plane](../suspended-projective-plane/index.md).
In the disjoint union of $X$ and $Y$, identify the common vertex of $X$
with the lower pole of $Y$. Give the resulting wedge the quotient topology
and denote the identified point by $p$.

## Description

The summand $Y$ contributes [torsion to integral homology](torsion-free-homology.md)
while leaving the [Euler characteristic](euler-characteristic-zero.md) equal to zero.
Every [continuous self-map has a fixed point](fixed-point-property.md).
