---
name: 'Post office metric space plus discrete power set of the reals'
aliases: []
construction:
  operator: sum
  args: [discrete-power-set-reals, post-office-metric]
lean:
  type: "TopologyByExample.DiscreteSourceCardinalities.PowerSetReals ⊕ TopologyByExample.PostOfficeMetric"
  module: TopologyByExample.Spaces.DiscreteSourceCardinalities
forms:
  subject: 'the disjoint sum of the post office metric space and the discrete power set of the reals'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [discrete power set of the reals](../discrete-power-set-reals/index.md) and the [post office metric space](../post-office-metric/index.md).

## Description

The space is [metrizable](../../theorems/sum-metrizable.md) and [almost discrete](../../theorems/sum-almost-discrete.md), and it has cardinality $2^{\mathfrak c}$. It is neither [locally countable](../../theorems/sum-locally-countable.md) nor [weakly locally compact](../../theorems/sum-weakly-locally-compact.md), because [the origin of the plane has no countable neighbourhood](../post-office-metric/locally-countable.md) and [no compact one](../post-office-metric/weakly-locally-compact.md).
