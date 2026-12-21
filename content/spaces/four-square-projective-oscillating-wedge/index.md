---
name: Seven-summand four-square wedge with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.CWFrame.Projective.Oscillating.nonempty}
lean:
  type: TopologyByExample.CWFrame.Projective.Oscillating.Space
  module: TopologyByExample.Spaces.CWFrameProjective
forms:
  subject: the seven-summand four-square wedge with an oscillating mapping cylinder
---
## Definition

Let $W$ be the [four-square wedge with two real projective planes](../four-square-projective-wedge/index.md)
and let $C$ be the [oscillating mapping cylinder](../oscillating-cylinder/index.md).
Identify the common vertex of $W$ with the left endpoint of the base of $C$
in their disjoint union. Give the wedge the quotient topology and call
the identified point $p$.

## Description

The cylinder introduces [infinitely many homeomorphism orbits](finitely-many-orbits.md).
The wedge still has the [fixed-point property](fixed-point-property.md)
and its [Euler characteristic is zero](euler-characteristic-zero.md).
