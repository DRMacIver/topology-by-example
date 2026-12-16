---
name: Product of the circle and the tailed figure-eight with an oscillating mapping cylinder
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Wild.WLoops
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the product of the circle and the tailed figure-eight with an oscillating mapping cylinder
---
## Definition

Choose a vertex in a finite CW structure on the
[product of the circle and the tailed figure-eight](../circle-cross-tailed-figure-eight/index.md). Identify this vertex
with the left endpoint of the base of the
[oscillating mapping cylinder](../oscillating-cylinder/index.md)
and give the resulting wedge the quotient topology.

## Description

Shrink the cylinder vertically to its base, then contract the base interval
to its left endpoint. This gives a strong deformation retraction of the
wedge onto the first summand. The wedge has
[infinitely many homeomorphism orbits](finitely-many-orbits.md).
