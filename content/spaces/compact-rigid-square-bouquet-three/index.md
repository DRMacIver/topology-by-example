---
name: Compact bouquet with three rigid squares at each height
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RepeatedBouquet.Compact.Space 3
  module: TopologyByExample.Spaces.RigidGapCompact
forms:
  subject: the compact bouquet with three rigid squares at each height
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md) and $p(t)$ the point
$(0,t)$ on the left edge of its base square. For each $t \in [0,1]$, take
three copies of $K$ and identify the marked points $p(t)$ of all the
copies at all heights to one point $o$.

Give this set the topology of the one-point compactification of the
disjoint sum of the punctured copies, with $o$ the point at infinity.

## Description

The bouquet is [connected](connected.md) and [nonseparable](separable.md).
Its homeomorphisms [permute the copies independently at each height](torsion-homeomorphism-group.md).
