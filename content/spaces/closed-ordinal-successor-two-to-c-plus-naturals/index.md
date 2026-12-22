---
name: 'The closed initial ordinal of $(2^{\mathfrak c})^+$ followed by a sequence'
aliases: []
construction:
  operator: sum
  args: [closed-ordinal-successor-two-to-c, discrete-naturals]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Order.succ (2 ^ Cardinal.continuum))) ⊕ ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of the closed initial ordinal of $(2^{\mathfrak c})^+$ and $\mathbb{N}$'
---
## Definition

Let $A$ be [the closed initial ordinal of $(2^{\mathfrak c})^+$](../closed-ordinal-successor-two-to-c/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup \mathbb{N}$, where
$\mathbb{N}$ is discrete.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place $\mathbb{N}$, in its usual order, after $A$.
It is [σ-compact](../../theorems/sum-sigma-compact.md) and
[not compact](../../theorems/sum-compact.md), since $\mathbb{N}$ is not compact. It has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
