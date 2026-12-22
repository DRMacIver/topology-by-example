---
name: 'Ordinal space $\omega^2 + \omega$'
aliases: []
construction:
  operator: sum
  args: [omega-squared-plus-one, discrete-naturals]
lean:
  type: Set.Iio TopologyByExample.SmallPropertySetWitnesses.omegaSquaredSuccessor ⊕ ℕ
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the ordinal space $\omega^2 + \omega$'
---
## Definition

Let $A$ be [the ordinal space $[0, \omega^2]$](../omega-squared-plus-one/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup \mathbb N$, where $\mathbb N$
is discrete. Equivalently, it is the ordinal $\omega^2 + \omega$ with its order topology, since $1 + \omega = \omega$.

## Description

The space is a [countable](../../theorems/sum-countable.md) [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md). It is
[not compact](../../theorems/sum-compact.md), since $\mathbb N$ is not compact, and it has the
[homeomorphism fixed-point property](homeomorphism-fixed-point-property.md).
