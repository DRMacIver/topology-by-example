---
name: 'Sierpiński space and the discrete space $\mathbb R$'
aliases: []
construction:
  operator: sum
  args: [sierpinski-space, discrete-reals]
lean:
  type: "Prop ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: 'the disjoint sum of the Sierpiński space and the discrete space $\mathbb R$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Sierpiński space](../sierpinski-space/index.md) and the [discrete space $\mathbb R$](../discrete-reals/index.md).

## Description

The space has cardinality $\mathfrak c$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [normal](../../theorems/sum-normal.md) and [extremally disconnected](../../theorems/sum-extremally-disconnected.md).
