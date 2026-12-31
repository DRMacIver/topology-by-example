---
name: 'Square of the polar space with $\alpha_1$'
requires: [tower-number-continuum]
construction:
  operator: product
  args: [polar-gap-one, polar-gap-one]
lean:
  type: 'TopologyByExample.Alpha.PolarGap.Carrier (TopologyByExample.Alpha.PolarGap.exists_of_continuum required_pos_tower_2d_number_2d_continuum).choose × TopologyByExample.Alpha.PolarGap.Carrier (TopologyByExample.Alpha.PolarGap.exists_of_continuum required_pos_tower_2d_number_2d_continuum).choose'
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the square of the polar space with $\alpha_1$'
---
## Definition

Assume [$\mathfrak t=\mathfrak c$](../../axioms/tower-number-continuum.md).
Give $X\times X$ the product topology, where $X$ is
[the polar space with $\alpha_1$](../polar-gap-one/index.md).

## Description

The square is [countable](../../theorems/product-countable.md),
[compact](../../theorems/product-compact.md) and has
[$\alpha_1$](../../theorems/product-alpha-1.md).
It has [unique sequential limits](../../theorems/product-unique-sequential-limits.md)
and [fails to be KC](kc-space.md), so it
[cannot be sequential](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

Thus even $\alpha_1$ and strict Fréchet–Urysohn selection in
both compact KC factors cannot replace regularity in the
[product theorem](../../theorems/product-alpha-3-frechet-regular-countably-compact.md).
