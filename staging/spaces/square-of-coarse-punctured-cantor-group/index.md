---
name: Square of the coarse topology on the punctured Cantor group
aliases: []
construction:
  operator: product
  args: [coarse-punctured-cantor-group, coarse-punctured-cantor-group]
lean:
  type: TopologyByExample.TamePieces.Q
  module: TopologyByExample.Spaces.TamePieces.CompactSets
forms:
  subject: the square of the coarse topology on the punctured Cantor group
---
## Definition

Let $W$ be [the punctured Cantor group with its coarse topology](../coarse-punctured-cantor-group/index.md).
The space is the [product](../../operators/product.md) $W\times W$. For $a,b\in W$ the set $W\times\{b\}$ is called a *row* and the
set $\{a\}\times W$ a *column*.

## Description

The [homeomorphisms](results/homeomorphisms.md) are the products of two homeomorphisms of $W$, possibly followed by the exchange of the
two coordinates. So [every homeomorphism has finite order](torsion-homeomorphism-group.md) and
[has a fixed point](homeomorphism-fixed-point-property.md), as in the space $W$ itself. As $W$ is
[strongly 2-homogeneous](../coarse-punctured-cantor-group/strongly-2-homogeneous.md), products of homeomorphisms of
$W$ act transitively on $W\times W$. On the other hand, a pair of points in one
row cannot be mapped to two points without a common coordinate, and the space is
[not strongly 2-homogeneous](strongly-2-homogeneous.md). It is also
[not strongly locally homogeneous](strongly-locally-homogeneous.md), in contrast to $W$.
