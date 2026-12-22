---
name: 'Ordinal space $\omega_1 \cdot 2$'
aliases: []
construction:
  operator: sum
  args: [omega-one-plus-one, omega-one]
lean:
  type: OnePoint TopologyByExample.OmegaOne ⊕ TopologyByExample.OmegaOne
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the ordinal space $\omega_1 \cdot 2$'
---
## Definition

Let $A = [0, \omega_1]$ be the [closed ordinal space](../omega-one-plus-one/index.md) and let $\omega_1$ be the
[first uncountable ordinal](../omega-one/index.md). The space is the [disjoint sum](../../operators/sum.md) $A \sqcup \omega_1$.
Equivalently, it is the ordinal $\omega_1 + \omega_1$ with its order topology, since $1 + \omega_1 = \omega_1$.

## Description

The space is an [ordinal space](../../theorems/sum-ordinal-space-compact-summand.md). It is
[not first countable](../../theorems/sum-first-countable.md), because [$A$ is not](../omega-one-plus-one/index.md), and
[not Lindelöf](../../theorems/sum-lindelof.md), because [$\omega_1$ is not](../omega-one/index.md).
