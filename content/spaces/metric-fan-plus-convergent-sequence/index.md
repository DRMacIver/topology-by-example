---
name: 'Metric fan and a convergent sequence'
aliases: []
construction:
  operator: sum
  args: [metric-fan, opc-discrete-naturals]
lean:
  type: "TopologyByExample.MetricFan ⊕ OnePoint ℕ"
  module: TopologyByExample.Spaces.DeterminedClassWitnesses
forms:
  subject: 'the disjoint sum of the metric fan and a convergent sequence'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [metric fan](../metric-fan/index.md) and the [convergent sequence $\mathbb N \cup \{\infty\}$](../opc-discrete-naturals/index.md).

## Description

It has exactly two points that are not isolated, the vertex of the fan and the limit of the sequence. Only the vertex has no compact neighbourhood, so [every homeomorphism fixes it](homeomorphism-fixed-point-property.md).
