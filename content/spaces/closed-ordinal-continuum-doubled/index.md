---
name: 'Two copies of the closed initial ordinal of $\mathfrak c$'
aliases: []
construction:
  operator: sum
  args: [closed-ordinal-continuum, closed-ordinal-continuum]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal Cardinal.continuum) ⊕ OnePoint (TopologyByExample.InitialOrdinal Cardinal.continuum)
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of two copies of the closed initial ordinal of $\mathfrak c$'
---
## Definition

Let $A$ be [the closed initial ordinal of $\mathfrak c$](../closed-ordinal-continuum/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup A$.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place the second copy of $A$ after the
first. It is [compact](../../theorems/sum-compact.md), and it does not have the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), although
[$A$ does](../closed-ordinal-continuum/homeomorphism-fixed-point-property.md).
