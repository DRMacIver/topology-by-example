---
name: Compact bouquet of rigid squares with countably many arms and three copies at zero
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ThinBouquet.Compact.Space TopologyByExample.ThinBouquet.sequence 3
  module: TopologyByExample.Spaces.RigidGapFiniteCompact
forms:
  subject: the compact bouquet of rigid squares with countably many arms and three copies at zero
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md), with $p(t)$ the
point $(0,t)$ on the left edge of its base square. Let $T$ be a countably infinite subset of $(0,1]$.
Take one copy of $K$ at each height $t \in T$ and three copies at height
zero. Identify the points $p(t)$ in their respective copies to a
single point $o$.

Give the bouquet the topology of the one-point compactification of the
disjoint sum of the punctured copies, with $o$ the point at infinity.

## Description

The bouquet is [connected](connected.md). Its [homeomorphisms](finite-homeomorphism-group.md)
are precisely the permutations of the three copies at height zero.
