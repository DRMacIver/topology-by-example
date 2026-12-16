---
name: Prism over the real projective three-space with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Wild.PRP3
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the prism over the real projective three-space with paired oscillating cylinders
---
## Definition

Choose a vertex $a$ in a finite CW structure on the
[real projective three-space](../real-projective-three-space/index.md) $X$. In the prism
$X\times[0,1]$ mark the two points $(a,0)$ and $(a,1)$.
Attach a copy of the [oscillating mapping cylinder](../oscillating-cylinder/index.md)
at each marked point by identifying the left endpoint of its base with
that point. Give the union the quotient topology.

## Description

Shrink both attached cylinders vertically to their bases, then contract
each base interval to its left endpoint. This is a deformation retraction onto the prism fixing the prism pointwise, and the
prism deformation retracts onto $X \times \{0\}$. The union has
[infinitely many homeomorphism orbits](finitely-many-orbits.md) and a
[fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md).
