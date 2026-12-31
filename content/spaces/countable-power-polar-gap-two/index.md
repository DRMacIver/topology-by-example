---
name: 'Countable power of the polar space of the tower partition'
construction:
  operator: countable-power
  args: [polar-gap-two]
lean:
  type: 'ℕ → TopologyByExample.Alpha.PolarGap.Carrier TopologyByExample.TwoSidedGap.towerPartition.cleared'
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the countable power of the polar space of the tower partition'
---
## Definition

Take the [countable power](../../operators/countable-power.md)
$X^{\mathbb N}$ of [the polar space of the tower partition](../polar-gap-two/index.md).

## Description

The power is [compact](../../theorems/countable-power-compact.md)
and retains [$\alpha_2$](../../theorems/countable-power-alpha-2.md)
and [unique sequential limits](../../theorems/countable-power-unique-sequential-limits.md).
Since the [square fails to be KC](../polar-gap-two-square/kc-space.md),
[so does the power](../../theorems/countable-power-kc-space.md).
It follows that the power is
[nonsequential](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

The compact factor is KC and strictly Fréchet–Urysohn.
This shows the role of regularity in the
[theorem on countable powers](../../theorems/countable-power-alpha-3-frechet-regular-countably-compact.md).
