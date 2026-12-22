---
name: 'Metric fan and the discrete space of cardinality $\aleph_\omega$'
aliases: []
construction:
  operator: sum
  args: [metric-fan, discrete-aleph-omega]
lean:
  type: "TopologyByExample.MetricFan ⊕ TopologyByExample.DiscreteAlephOmega.Space"
  module: TopologyByExample.Spaces.LeafBundle019
forms:
  subject: 'the disjoint sum of the metric fan and the discrete space of cardinality $\aleph_\omega$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [metric fan](../metric-fan/index.md) and the [discrete space of cardinality $\aleph_\omega$](../discrete-aleph-omega/index.md).

## Description

The space has cardinality $\aleph_\omega$ and [exactly one point that is not isolated](../../theorems/sum-almost-discrete.md). It is [metrizable](../../theorems/sum-metrizable.md). The vertex of the fan has [no compact neighbourhood](../metric-fan/weakly-locally-compact.md), but every point of the sum has [a countable neighbourhood](../../theorems/sum-locally-countable.md).
