---
name: Cylinder on the product of the two-sphere and the real projective three-space
construction:
  operator: product
  args: [sphere-cross-rp3, unit-interval]
lean:
  type: "(TopologyByExample.EuclSphere 2 × TopologyByExample.RealProjectiveThreeSpace) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the two-sphere and the real projective three-space
---
## Definition

Let $B$ be the [product of the two-sphere and the real projective three-space](../sphere-cross-rp3/index.md). The cylinder is $B\times I$, where $I$ is the
[closed unit interval](../unit-interval/index.md).

## Description

The maps $(x,s)\mapsto(x,(1-t)s)$, $t\in I$, deformation retract the cylinder
onto its lower end $B\times\{0\}$, a copy of $B$. Every map $(x,s)\mapsto(x,\max(s,t))$
with $t>0$ misses the lower end, while every deformation of the identity reaches
each interior point at some positive time, so the cylinder is
[not homogeneous](homogeneous.md).
