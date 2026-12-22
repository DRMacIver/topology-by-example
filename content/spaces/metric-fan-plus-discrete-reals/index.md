---
name: 'Metric fan and the discrete space $\mathbb R$'
aliases: []
construction:
  operator: sum
  args: [metric-fan, discrete-reals]
lean:
  type: "TopologyByExample.MetricFan ⊕ WithDiscreteTopology ℝ"
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: 'the disjoint sum of the metric fan and the discrete space $\mathbb R$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [metric fan](../metric-fan/index.md) and the [discrete space $\mathbb R$](../discrete-reals/index.md).

## Description

The space has cardinality $\mathfrak c$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [metrizable](../../theorems/sum-metrizable.md). The vertex of the fan has [no compact neighbourhood](../metric-fan/weakly-locally-compact.md), but every point of the sum has [a countable neighbourhood](../../theorems/sum-locally-countable.md).
