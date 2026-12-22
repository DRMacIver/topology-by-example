---
name: 'Two copies of the closed initial ordinal of $(2^{\mathfrak c})^+$'
aliases: []
construction:
  operator: sum
  args: [closed-ordinal-successor-two-to-c, closed-ordinal-successor-two-to-c]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) ⊕ OnePoint (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum)))
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of two copies of the closed initial ordinal of $(2^{\mathfrak c})^+$'
---
## Definition

Let $A$ be [the closed initial ordinal of $(2^{\mathfrak c})^+$](../closed-ordinal-successor-two-to-c/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup A$.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place the second copy of $A$ after the
first. It is [compact](../../theorems/sum-compact.md), and it does not have the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md), although
[$A$ does](../closed-ordinal-successor-two-to-c/homeomorphism-fixed-point-property.md).
