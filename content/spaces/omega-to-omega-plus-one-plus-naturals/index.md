---
name: 'Ordinal space $\omega^\omega + \omega$'
aliases: []
construction:
  operator: sum
  args: [omega-to-omega-plus-one, discrete-naturals]
lean:
  type: Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaToOmegaSuccessor ⊕ ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the ordinal space $\omega^\omega + \omega$'
---
## Definition

Let $A$ be [the ordinal space $[0, \omega^\omega]$](../omega-to-omega-plus-one/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup \mathbb N$, where $\mathbb N$
is discrete. Equivalently, it is the ordinal $\omega^\omega + \omega$ with its order topology, since $1 + \omega = \omega$.

## Description

The space is a [countable](../../theorems/sum-countable.md) [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md). It is
[not compact](../../theorems/sum-compact.md), since $\mathbb N$ is not compact, and it has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
