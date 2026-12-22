---
name: 'Excluded point topology on three points and the discrete space $\mathbb R$'
aliases: []
construction:
  operator: sum
  args: [excluded-point-countable, discrete-reals]
lean:
  type: "TopologyByExample.OpenExtension Bool ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: 'the disjoint sum of the excluded point topology on three points and the discrete space $\mathbb R$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [excluded point topology on three points](../excluded-point-countable/index.md) and the [discrete space $\mathbb R$](../discrete-reals/index.md). The points of the first summand are $0$, $1$ and $p$, and its open sets are the whole summand and the sets that do not contain $p$.

## Description

The space has cardinality $\mathfrak c$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [normal](../../theorems/sum-normal.md) and [not extremally disconnected](../../theorems/sum-extremally-disconnected.md).
