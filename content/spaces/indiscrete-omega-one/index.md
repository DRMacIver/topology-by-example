---
name: 'Indiscrete $\omega_1$'
aliases: []
family: indiscrete-spaces
hypothesis: [nontrivial]
hypothesis_phrase: $X$ has at least two points
order: 8
witness:
  X: WithTopology TopologyByExample.OmegaOne ⊤
witness_proofs:
  nontrivial: TopologyByExample.IndiscreteOrdinals.omega_one_nontrivial
example: 'the set $\omega_1$ of countable ordinals'
example_name: 'the indiscrete space $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Theorems.OrdinalProfiles
forms:
  subject: 'the indiscrete space $\omega_1$'
---
## Definition

The space is the set $\omega_1$ of countable ordinals with the indiscrete topology, in which the only open sets are the empty set
and the whole space.

## Description

It belongs to the [family of indiscrete spaces](../../families/indiscrete-spaces/index.md) and has
[cardinality $\aleph_1$](cardinality-aleph-one.md).
