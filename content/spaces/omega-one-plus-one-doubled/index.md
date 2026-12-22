---
name: 'Two copies of the closed ordinal space $[0, \omega_1]$'
aliases: []
construction:
  operator: sum
  args: [omega-one-plus-one, omega-one-plus-one]
lean:
  type: OnePoint TopologyByExample.OmegaOne ⊕ OnePoint TopologyByExample.OmegaOne
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of two copies of the closed ordinal space $[0, \omega_1]$'
---
## Definition

Let $A$ be [the closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup A$.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place the second copy of $A$ after the
first. It is [compact](../../theorems/sum-compact.md), and it does not have the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), although
[$A$ does](../../theorems/one-point-compactification-first-countable-orbits.md).
