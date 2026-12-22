---
name: 'Two metric fans'
aliases: []
construction:
  operator: sum
  args: [metric-fan, metric-fan]
lean:
  type: "TopologyByExample.MetricFan ⊕ TopologyByExample.MetricFan"
  module: TopologyByExample.Spaces.DeterminedClassWitnesses
forms:
  subject: 'the disjoint sum of two metric fans'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of two copies of the [metric fan](../metric-fan/index.md).

## Description

It is [countable](../../theorems/sum-countable.md) and [metrizable](../../theorems/sum-metrizable.md), since the metric fan has both properties. The two vertices are the only points of the space that are not isolated. Exchanging the two fans shows that it does not have the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
