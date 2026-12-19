---
name: Uniform bouquet of rigid squares with countably many arms and three copies at zero
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinBouquet.Uniform.Space TopologyByExample.ThinBouquet.sequence 3
  module: TopologyByExample.Spaces.RigidGapFiniteMetric
forms:
  subject: the uniform bouquet of rigid squares with countably many arms and three copies at zero
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md), with $p(t)$ the
point $(0,t)$ on the left edge of its base square. Let $T$ be a countably infinite subset of $(0,1]$.
Take one copy of $K$ at each height $t \in T$ and three copies at height
zero. Identify the points $p(t)$ in their respective copies to a
single point $o$.

Give $K$ a compatible metric. Use the
[uniform metric construction](../rigid-square-bouquet/index.md) with
one coordinate for each copy. In a coordinate of height $t$ the value
at $o$ is $p(t)$, and a point of that copy may vary only in that coordinate.

## Description

The bouquet is [connected](connected.md). Its [homeomorphisms](finite-homeomorphism-group.md)
are precisely the permutations of the three copies at height zero.
