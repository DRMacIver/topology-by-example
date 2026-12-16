---
name: Cylinder on the theta graph with paired oscillating cylinders
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Wild.PTheta
  module: TopologyByExample.Spaces.CWComplexes.Bundle08
forms:
  subject: the cylinder on the theta graph with paired oscillating cylinders
---
## Definition

Let $X$ be the [theta graph](../theta-graph/index.md), with vertices
$u$ and $v$. In the [cylinder](../theta-cylinder/index.md)
$X\times[0,1]$ mark the points $(u,0)$ and $(v,1)$.
Attach a copy of the [oscillating mapping cylinder](../oscillating-cylinder/index.md)
at each marked point by identifying the left endpoint of its base with
that point. Give the union the quotient topology.

## Description

Shrink both attached cylinders vertically to their bases, then contract
each base interval to its left endpoint. This leaves the prism, which
deformation retracts onto $X$ at height zero. The union has
[infinitely many homeomorphism orbits](finitely-many-orbits.md) and a
[fixed-point-free homeomorphism](homeomorphism-fixed-point-property.md).
