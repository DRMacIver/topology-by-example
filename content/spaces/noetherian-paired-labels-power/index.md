---
name: Countable power of the Noetherian space with paired labels
construction:
  operator: countable-power
  args: [noetherian-paired-labels]
lean:
  type: 'ℕ → TopologyByExample.Alpha.NoethLabels.Point'
  module: TopologyByExample.Spaces.AlphaProductsNoethSquare
forms:
  subject: the countable power of the Noetherian space with paired labels
---
## Definition

Let $X$ be the [Noetherian space with paired labels](../noetherian-paired-labels/index.md).
Take the [countable power](../../operators/countable-power.md)
$X^{\mathbb N}$ with the product topology.

## Description

This space is
[sequential](../../theorems/countable-power-sequential-core-compact.md).
Its [failure of $\alpha_4$](alpha-4.md) already occurs in the
[square](../noetherian-paired-labels-square/index.md).
That subspace also witnesses failure of the Fréchet–Urysohn property.
