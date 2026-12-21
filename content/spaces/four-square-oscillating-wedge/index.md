---
name: Five-summand four-square wedge with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.Oscillation.nonempty}
lean:
  type: TopologyByExample.CWFrame.Oscillation.Space
  module: TopologyByExample.Spaces.CWFrameOscillation
forms:
  subject: the five-summand four-square wedge with an oscillating mapping cylinder
---
## Definition

Let $X$ be the [wedge of the four-square complex with four suspended projective planes](../four-square-suspension-wedge/index.md).
Let $C$ be the [oscillating mapping cylinder](../oscillating-cylinder/index.md).
In the disjoint union of $X$ and $C$, identify the common vertex of $X$
with the left endpoint of the base of $C$. Denote this point by $p$
and give the wedge the quotient topology.

## Description

The cylinder [retracts by deformation](simply-connected.md) to the attachment
point. The wedge has [Euler characteristic zero](euler-characteristic-zero.md)
and the [fixed-point property](fixed-point-property.md).
The cylinder contributes [infinitely many homeomorphism orbits](finitely-many-orbits.md).
