---
name: 'Countable power of the polar space with $\alpha_1$'
requires: [tower-number-continuum]
construction:
  operator: countable-power
  args: [polar-gap-one]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PolarGap.Carrier (TopologyByExample.Alpha.PolarGap.exists_of_continuum required_pos_tower_2d_number_2d_continuum).choose'
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the countable power of the polar space with $\alpha_1$'
---
## Definition

Assume [$\mathfrak t=\mathfrak c$](../../axioms/tower-number-continuum.md).
Take the [countable power](../../operators/countable-power.md)
$X^{\mathbb N}$ of [the polar space with $\alpha_1$](../polar-gap-one/index.md).

## Description

The power is [compact](../../theorems/countable-power-compact.md)
and retains [$\alpha_1$](../../theorems/countable-power-alpha-1.md)
and [unique sequential limits](../../theorems/countable-power-unique-sequential-limits.md).
Since the [square fails to be KC](../polar-gap-one-square/kc-space.md),
[so does the power](../../theorems/countable-power-kc-space.md).
It follows that the power is
[nonsequential](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

The compact KC factor is strictly Fréchet–Urysohn with $\alpha_1$.
Consequently even these hypotheses do not allow regularity to be
dropped from the [theorem on countable powers](../../theorems/countable-power-alpha-3-frechet-regular-countably-compact.md).
