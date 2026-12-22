---
name: 'Two metric fans and two copies of $[0, \omega^\omega]$'
aliases: []
construction:
  operator: sum
  args: [metric-fan-plus-omega-to-omega, metric-fan-plus-omega-to-omega]
lean:
  type: "(TopologyByExample.MetricFan ⊕ Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor) ⊕ (TopologyByExample.MetricFan ⊕ Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor)"
  module: TopologyByExample.Spaces.DeterminedClassWitnesses
forms:
  subject: 'the disjoint sum of two metric fans and two copies of $[0, \omega^\omega]$'
---
## Definition

Let $Y$ be the [disjoint sum of the metric fan and $[0, \omega^\omega]$](../metric-fan-plus-omega-to-omega/index.md). The space is the [disjoint sum](../../operators/sum.md) $Y \sqcup Y$.

## Description

It does not have [finite Cantor–Bendixson rank](../../theorems/sum-finite-cantor-bendixson-rank.md), because [$[0, \omega^\omega]$ does not](../omega-to-omega-plus-one/finite-cantor-bendixson-rank.md). Exchanging the two copies of $Y$ shows that it does not have the [homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), although [$Y$ does](../metric-fan-plus-omega-to-omega/homeomorphism-fixed-point-property.md).
