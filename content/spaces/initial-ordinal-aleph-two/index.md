---
name: 'Initial ordinal $\omega_2$'
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.InitialOrdinal.aleph_two_nonempty}
lean:
  type: TopologyByExample.InitialOrdinal (Cardinal.aleph 2)
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the initial ordinal $\omega_2$'
---
## Definition

Let $\omega_2$ be the least ordinal of cardinality $\aleph_2$, viewed as the set of all smaller ordinals, with its order
topology.

## Description

This [ordinal space](ordinal-space.md) is [not Lindelöf](lindelof.md). Whether its cardinality $\aleph_2$ is
[at most $\mathfrak c$](cardinality-at-most-c.md), [less than $\mathfrak c$](cardinality-less-than-c.md) or
[less than $2^{\mathfrak c}$](cardinality-less-than-2-to-c.md) is independent of ZFC.
