---
name: 'Countable power of the $\alpha_{4}$ matrix with Fréchet–Urysohn power'
construction:
  operator: countable-power
  args: [power-matrix-alpha-4]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PowerMatrices.Point (TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.four required_pos_tower_2d_number_2d_continuum)'
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the countable power of the $\alpha_{4}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Take the [countable power](../../operators/countable-power.md)
of [the $\alpha_{4}$ matrix with Fréchet–Urysohn countable power](../power-matrix-alpha-4/index.md)
with the product topology.

## Description

The power is [Fréchet–Urysohn](frechet-urysohn.md).
Thus it is [strongly Fréchet–Urysohn](../../theorems/countable-power-frechet-implies-strongly-frechet-urysohn.md)
and [has $\alpha_4$](../../theorems/strongly-frechet-urysohn-implies-alpha-4.md).
It [fails $\alpha_3$](../../theorems/countable-power-alpha-3.md)
because the base does. Compare the
[matrix with incompatible diagonals](../paired-alpha-matrix/index.md),
whose countable power [fails $\alpha_4$](../paired-alpha-power/alpha-4.md).
