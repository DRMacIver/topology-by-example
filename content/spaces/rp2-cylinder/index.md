---
name: Cylinder on the real projective plane
construction:
  operator: product
  args: [real-projective-plane, unit-interval]
lean:
  type: "TopologyByExample.RealProjectivePlane × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the real projective plane
---
## Definition

Let $B$ be the [real projective plane](../real-projective-plane/index.md). The cylinder is $B\times I$, where $I$ is the
[closed unit interval](../unit-interval/index.md).

## Description

The maps $(x,s)\mapsto(x,(1-t)s)$, $t\in I$, deformation retract the cylinder
onto its lower end $B\times\{0\}$, a copy of $B$. Every map $(x,s)\mapsto(x,\max(s,t))$
with $t>0$ misses the lower end, while every deformation of the identity reaches
each interior point at some positive time, so the cylinder is
[not homogeneous](homogeneous.md).
