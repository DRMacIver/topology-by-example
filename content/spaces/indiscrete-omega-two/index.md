---
name: 'Indiscrete $\omega_2$'
aliases: []
family: indiscrete-spaces
hypothesis: [nontrivial]
hypothesis_phrase: $X$ has at least two points
order: 9
witness:
  X: WithTopology (TopologyByExample.InitialOrdinal (Cardinal.aleph 2)) ⊤
witness_proofs:
  nontrivial: TopologyByExample.IndiscreteOrdinals.aleph_two_nontrivial
example: 'the least ordinal $\omega_2$ of cardinality $\aleph_2$'
example_name: 'the indiscrete space $\omega_2$'
construction: base
lean:
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the indiscrete space $\omega_2$'
---
## Definition

The space is the least ordinal $\omega_2$ of cardinality $\aleph_2$, viewed as the set of all smaller ordinals, with the
indiscrete topology, in which the only open sets are the empty set and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md). Whether its cardinality
$\aleph_2$ is [less than $\mathfrak c$](cardinality-less-than-c.md) or
[less than $2^{\mathfrak c}$](cardinality-less-than-2-to-c.md) is independent of ZFC.
