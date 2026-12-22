---
name: 'Metric fan and $[0, \omega^\omega]$'
aliases: []
construction:
  operator: sum
  args: [metric-fan, omega-to-omega-plus-one]
lean:
  type: "TopologyByExample.MetricFan ⊕ Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor"
  module: TopologyByExample.Spaces.DeterminedClassWitnesses
forms:
  subject: 'the disjoint sum of the metric fan and $[0, \omega^\omega]$'
---
## Definition

The space is the [disjoint sum](../../operators/sum.md) of the [metric fan](../metric-fan/index.md) and the ordinal space [$[0, \omega^\omega]$](../omega-to-omega-plus-one/index.md).

## Description

Its only point without a compact neighbourhood is the vertex of the fan, so [every homeomorphism fixes the vertex](homeomorphism-fixed-point-property.md). It does not have [finite Cantor–Bendixson rank](../../theorems/sum-finite-cantor-bendixson-rank.md), because [its summand $[0, \omega^\omega]$ does not](../omega-to-omega-plus-one/finite-cantor-bendixson-rank.md).
