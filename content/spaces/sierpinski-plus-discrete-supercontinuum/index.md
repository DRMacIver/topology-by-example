---
name: 'Sierpiński space and the discrete double power set of the reals'
aliases: []
construction:
  operator: sum
  args: [sierpinski-space, discrete-supercontinuum]
lean:
  type: "Prop ⊕ TopologyByExample.SizeTwoGapResolutions.DiscreteSuperContinuum"
  module: TopologyByExample.Theorems.SizeTwoGapResolutions
forms:
  subject: 'the disjoint sum of the Sierpiński space and the discrete double power set of the reals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Sierpiński space](../sierpinski-space/index.md) and the [discrete double power set of the reals](../discrete-supercontinuum/index.md).

## Description

The space is of cardinality greater than $2^{\mathfrak c}$. It has [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md), and it is [locally finite](../../properties/locally-finite.md), because one summand is finite and every point of the other is isolated. It is [normal](../../theorems/sum-normal.md) and [extremally disconnected](../../theorems/sum-extremally-disconnected.md).
