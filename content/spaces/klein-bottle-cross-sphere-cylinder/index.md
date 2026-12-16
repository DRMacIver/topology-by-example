---
name: Cylinder on the product of the Klein bottle and the two-sphere
construction:
  operator: product
  args: [klein-bottle-cross-sphere, unit-interval]
lean:
  type: "(TopologyByExample.CWKleinBottle × TopologyByExample.EuclSphere 2) × unitInterval"
  module: TopologyByExample.Spaces.CWComplexes.Bundle07
forms:
  subject: the cylinder on the product of the Klein bottle and the two-sphere
---
## Definition

Let $B$ be the [product of the Klein bottle and the two-sphere](../klein-bottle-cross-sphere/index.md). The cylinder is $B\times I$, where $I$ is the
[closed unit interval](../unit-interval/index.md).

## Description

The maps $(x,s)\mapsto(x,(1-t)s)$, $t\in I$, deformation retract the cylinder
onto its lower end $B\times\{0\}$, a copy of $B$. Every map $(x,s)\mapsto(x,\max(s,t))$
with $t>0$ misses the lower end, while every deformation of the identity reaches
each interior point at some positive time, so the cylinder is
[not homogeneous](homogeneous.md).
