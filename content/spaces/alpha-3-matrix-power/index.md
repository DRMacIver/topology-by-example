---
name: 'Countable power of the $\alpha_{3}$ matrix with Fréchet–Urysohn power'
construction:
  operator: countable-power
  args: [power-matrix-alpha-3]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PowerMatrices.Point (TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.three required_pos_tower_2d_number_2d_continuum)'
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the countable power of the $\alpha_{3}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Take the [countable power](../../operators/countable-power.md)
of [the $\alpha_{3}$ matrix with Fréchet–Urysohn countable power](../power-matrix-alpha-3/index.md)
with the product topology.

## Description

The power is [Fréchet–Urysohn](frechet-urysohn.md).
The power [has $\alpha_3$](../../theorems/countable-power-alpha-3.md)
but [fails $\alpha_2$](../../theorems/countable-power-alpha-2.md).
Both conclusions follow from the corresponding properties of the
[base](../power-matrix-alpha-3/index.md).
