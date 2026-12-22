---
name: 'The closed ordinal space $[0, \omega_2]$ followed by a sequence'
aliases: []
construction:
  operator: sum
  args: [closed-ordinal-aleph-two, discrete-naturals]
lean:
  type: OnePoint (TopologyByExample.InitialOrdinal (Cardinal.aleph 2)) ⊕ ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the sum of the closed ordinal space $[0, \omega_2]$ and $\mathbb{N}$'
---
## Definition

Let $A$ be [the closed ordinal space $[0, \omega_2]$](../closed-ordinal-aleph-two/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup \mathbb{N}$, where
$\mathbb{N}$ is discrete.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md): place $\mathbb{N}$, in its usual order, after $A$.
It is [σ-compact](../../theorems/sum-sigma-compact.md) and
[not compact](../../theorems/sum-compact.md), since $\mathbb{N}$ is not compact. It has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
