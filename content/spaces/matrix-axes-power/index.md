---
name: 'Countable power of the union of the matrix axes'
construction:
  operator: countable-power
  args: [matrix-axes]
lean:
  type: 'ℕ → TopologyByExample.Alpha.Axes.Example required_pos_tower_2d_number_2d_continuum'
  module: TopologyByExample.Theorems.AlphaProductsAxesModel
forms:
  subject: the countable power of the union of the matrix axes
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Let $X$ be the [union of the matrix axes](../matrix-axes/index.md).
Take its [countable power](../../operators/countable-power.md)
$X^{\mathbb N}$ with the product topology.

## Description

Although [all finite powers](../../theorems/alpha-4-finite-powers.md)
are strongly Fréchet–Urysohn, this power is
[nonsequential](sequential.md) and [fails $\alpha_4$](alpha-4.md).
It still has [countable strong fan tightness](countable-strong-fan-tightness.md).
