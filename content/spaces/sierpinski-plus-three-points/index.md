---
name: 'Sierpiński space with three isolated points'
aliases: []
construction:
  operator: sum
  args: [sierpinski-space, three-point-discrete]
lean:
  type: "Prop ⊕ TopologyByExample.ThreePointDiscrete"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the disjoint sum of the Sierpiński space and three isolated points'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Sierpiński space](../sierpinski-space/index.md) and the [three-point discrete space](../three-point-discrete/index.md).

## Description

The space is a [finite](../../theorems/sum-finite.md) [door space](../../theorems/sum-door-discrete.md) and not [T₁](../../theorems/sum-t1.md), so [every homeomorphism has a fixed point](../../theorems/door-not-t1-implies-homeomorphism-fixed-point-property.md). It is [normal](../../theorems/sum-normal.md) and [extremally disconnected](../../theorems/sum-extremally-disconnected.md).
