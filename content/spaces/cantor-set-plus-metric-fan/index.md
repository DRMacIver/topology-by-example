---
name: "Cantor set plus metric fan"
aliases: []
construction:
  operator: sum
  args: [cantor-set, metric-fan]
lean:
  type: "(ℕ → Bool) ⊕ TopologyByExample.MetricFan"
  module: TopologyByExample.Spaces.SparseTwin003
forms:
  subject: "the disjoint union of the Cantor set and the metric fan"
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [Cantor set](../cantor-set/index.md) and the [metric fan](../metric-fan/index.md).

## Description

It is a zero-dimensional, linearly orderable, $\sigma$-compact Polish space that is neither locally compact nor scattered.
