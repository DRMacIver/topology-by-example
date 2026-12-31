---
name: 'Countable power of the $\alpha_{2}$ matrix with Fréchet–Urysohn power'
construction:
  operator: countable-power
  args: [power-matrix-alpha-2]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PowerMatrices.Point (TopologyByExample.Alpha.PowerMatrices.model TopologyByExample.Alpha.Matrix.two required_pos_tower_2d_number_2d_continuum)'
  module: TopologyByExample.Theorems.AlphaProductsTestSpace
forms:
  subject: 'the countable power of the $\alpha_{2}$ matrix with Fréchet–Urysohn countable power'
---
## Definition

Assume [the tower number equals the continuum](../../axioms/tower-number-continuum.md).
Take the [countable power](../../operators/countable-power.md)
of [the $\alpha_{2}$ matrix with Fréchet–Urysohn countable power](../power-matrix-alpha-2/index.md)
with the product topology.

## Description

The power is [Fréchet–Urysohn](frechet-urysohn.md).
The power [has $\alpha_2$](../../theorems/countable-power-alpha-2.md),
so it is [strictly Fréchet–Urysohn](../../theorems/frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md).
It fails $\alpha_{1.5}$, since this property is
[hereditary](../../theorems/alpha-properties-hereditary.md)
and the base, which embeds as the constant sequences,
[fails it](../power-matrix-alpha-2/index.md).
