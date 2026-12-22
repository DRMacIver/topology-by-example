---
name: 'Metric fan and the discrete space of successors of countable limit ordinals'
aliases: []
construction:
  operator: sum
  args: [metric-fan, discrete-ordinal-limit-successors]
lean:
  type: "TopologyByExample.MetricFan ⊕ TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: 'the disjoint sum of the metric fan and the discrete space of successors of countable limit ordinals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [metric fan](../metric-fan/index.md) and the [discrete space of successors of countable limit ordinals](../discrete-ordinal-limit-successors/index.md).

## Description

The space has cardinality $\aleph_1$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [metrizable](../../theorems/sum-metrizable.md). The vertex of the fan has [no compact neighbourhood](../metric-fan/weakly-locally-compact.md), but every point of the sum has [a countable neighbourhood](../../theorems/sum-locally-countable.md).
