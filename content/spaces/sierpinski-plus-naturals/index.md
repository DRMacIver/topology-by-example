---
name: 'Sierpiński space and the natural numbers'
aliases: []
construction:
  operator: sum
  args: [sierpinski-space, discrete-naturals]
lean:
  type: "Prop ⊕ ℕ"
  module: TopologyByExample.Theorems.DoorSymmetry
forms:
  subject: 'the disjoint sum of the Sierpiński space and the discrete natural numbers'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Sierpiński space](../sierpinski-space/index.md) and the [discrete natural numbers](../discrete-naturals/index.md).

## Description

The space is [countable](../../theorems/sum-countable.md). It has [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md), and it is [locally finite](../../properties/locally-finite.md), because one summand is finite and every point of the other is isolated. It is [normal](../../theorems/sum-normal.md) and [extremally disconnected](../../theorems/sum-extremally-disconnected.md).
