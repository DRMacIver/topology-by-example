---
name: 'Square of the polar space of the tower partition'
construction:
  operator: product
  args: [polar-gap-two, polar-gap-two]
lean:
  type: 'TopologyByExample.Alpha.PolarGap.Carrier TopologyByExample.TwoSidedGap.towerPartition.cleared × TopologyByExample.Alpha.PolarGap.Carrier TopologyByExample.TwoSidedGap.towerPartition.cleared'
  module: TopologyByExample.Spaces.AlphaTwoPolar
forms:
  subject: 'the square of the polar space of the tower partition'
---
## Definition

Give $X\times X$ the product topology, where $X$ is
[the polar space of the tower partition](../polar-gap-two/index.md).

## Description

The square is [countable](../../theorems/product-countable.md),
[compact](../../theorems/product-compact.md) and has
[$\alpha_2$](../../theorems/product-alpha-2.md).
It has [unique sequential limits](../../theorems/product-unique-sequential-limits.md)
and [fails to be KC](kc-space.md), so it
[cannot be sequential](../../theorems/sequential-unique-sequential-limits-implies-kc.md).

The factor is strictly Fréchet–Urysohn. Thus compactness and the
KC property together do not suffice in place of regularity in the
[Fréchet–Urysohn product theorem](../../theorems/product-alpha-3-frechet-regular-countably-compact.md).
