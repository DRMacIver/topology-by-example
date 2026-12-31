---
name: 'Countable power of the $\alpha_{1.5}$ matrix with Fréchet–Urysohn power'
construction:
  operator: countable-power
  args: [power-matrix-alpha-1-5]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PowerMatrices.Point (TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.half required_pos_tower_2d_number_2d_continuum)'
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the countable power of the $\alpha_{1.5}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Take the [countable power](../../operators/countable-power.md)
of [the $\alpha_{1.5}$ matrix with Fréchet–Urysohn countable power](../power-matrix-alpha-1-5/index.md)
with the product topology.

## Description

The power is [Fréchet–Urysohn](frechet-urysohn.md).
The base has [$\alpha_{1.5}$](../power-matrix-alpha-1-5/index.md),
so it [has $\alpha_2$](../../theorems/alpha-1-5-implies-alpha-2.md).
The power [retains $\alpha_2$](../../theorems/countable-power-alpha-2.md)
but [loses $\alpha_{1.5}$](../../theorems/countable-power-alpha-1-5.md)
since the base fails $\alpha_1$.
