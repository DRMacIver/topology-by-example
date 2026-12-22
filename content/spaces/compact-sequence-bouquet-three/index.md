---
name: Compact metric bouquet with three rigid squares at each of countably many heights
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.RepeatedBouquet.Compact.Bouquet TopologyByExample.RepeatedBouquet.Compact.heights 3
  module: TopologyByExample.Spaces.RigidGapCompact
forms:
  subject: the compact metric bouquet with three rigid squares at each of countably many heights
---
## Definition

Let $K$ be the [rigid square](../rigid-square/index.md) and $p(t)$ the point
$(0,t)$ on the left edge of its base square. Choose distinct
heights $t_0,t_1,\ldots$ in $(0,1]$. At each of these heights take
three copies of $K$ and identify the marked points $p(t)$ of all the
copies at all heights to one point $o$.

Give this set the topology of the one-point compactification of the
disjoint sum of the punctured copies, with $o$ the point at infinity.

## Description

The bouquet is [connected](connected.md) and [metrizable](metrizable.md).
Its homeomorphisms [permute the copies independently at each of countably many heights](torsion-homeomorphism-group.md).
