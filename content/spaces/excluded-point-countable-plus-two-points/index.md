---
name: 'Excluded point topology on three points with two isolated points'
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, finite-discrete]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ Bool"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the disjoint sum of the excluded point topology on three points and two isolated points'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on three points](../excluded-point-countable/index.md) and the [two-point discrete space](../finite-discrete/index.md). The points of the first summand are $0$, $1$ and $p$, and its open sets are the whole summand and the sets that do not contain $p$.

## Description

The space is a [finite](../../theorems/sum-finite.md) [door space](../../theorems/sum-door-discrete.md) and not [T₁](../../theorems/sum-t1.md), so [every homeomorphism has a fixed point](../../theorems/door-not-t1-implies-homeomorphism-fixed-point-property.md). It is [normal](../../theorems/sum-normal.md) and [not extremally disconnected](../../theorems/sum-extremally-disconnected.md).
