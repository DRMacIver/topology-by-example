---
name: 'Particular point topology on three points with three isolated points'
aliases: []
construction:
  operator: sum
  args: [particular-point-finite, three-point-discrete]
lean:
  type: "TopologyByExample.ClosedExtension Bool ⊕ TopologyByExample.ThreePointDiscrete"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the disjoint sum of the particular point topology on three points and three isolated points'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [particular point topology on three points](../particular-point-finite/index.md) and the [three-point discrete space](../three-point-discrete/index.md).

## Description

The space is a [finite](../../theorems/sum-finite.md) [door space](../../theorems/sum-door-discrete.md) and not [T₁](../../theorems/sum-t1.md), so [every homeomorphism has a fixed point](../../theorems/door-not-t1-implies-homeomorphism-fixed-point-property.md). It is [extremally disconnected](../../theorems/sum-extremally-disconnected.md) and [not normal](../../theorems/sum-normal.md).
