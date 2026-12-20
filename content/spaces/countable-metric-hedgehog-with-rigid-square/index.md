---
name: Countable metric hedgehog with a rigid square
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.Spaces.CountableMetricHedgehog.Square.Space
  module: TopologyByExample.Spaces.CountableActionsSpineSquare
forms:
  subject: the countable metric hedgehog with a rigid square
---
## Definition

Let $H$ be the [countable metric hedgehog](../countable-metric-hedgehog/index.md)
with origin $0$ and let $K$ be the [rigid square](../rigid-square/index.md)
with lower left corner $p$. Join them by taking the subspace
$$
 X=(H\times\{p\})\cup(\{0\}\times K)\subseteq H\times K.
$$

## Description

The space is [connected](connected.md) and [metrizable](metrizable.md).
Attaching the square produces [infinitely many orbits](finitely-many-orbits.md)
while preserving the [failure of compact-open inversion](compact-open-homeo-group.md).
