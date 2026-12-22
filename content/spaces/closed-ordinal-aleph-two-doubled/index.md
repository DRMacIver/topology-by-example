---
name: 'Two copies of the closed ordinal space $[0, \omega_2]$'
aliases: []
construction:
  operator: sum
  args: [closed-ordinal-aleph-two, closed-ordinal-aleph-two]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Cardinal.aleph 2)) ⊕ OnePoint (TopologyByExample.InitialOrdinal (Cardinal.aleph 2))
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of two copies of the closed ordinal space $[0, \omega_2]$'
---
## Definition

Let $A$ be [the closed ordinal space $[0, \omega_2]$](../closed-ordinal-aleph-two/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup A$.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place the second copy of $A$ after the
first. It is [compact](../../theorems/sum-compact.md), and it does not have the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), although
[$A$ does](../closed-ordinal-aleph-two/homeomorphism-fixed-point-property.md).
