---
name: 'Discrete $\omega_2$'
aliases: []
family: discrete-spaces
hypothesis: [uncountable]
hypothesis_phrase: '$X$ is uncountable'
order: 9
witness:
  X: TopologyByExample.DiscreteAlephTwo.Space
witness_proofs:
  uncountable: TopologyByExample.DiscreteAlephTwo.uncountable
example: 'the least ordinal $\omega_2$ of cardinality $\aleph_2$'
example_name: 'the discrete space $\omega_2$'
construction: base
lean:
  module: TopologyByExample.Spaces.DeterminedClassWitnesses
forms:
  subject: 'the discrete space $\omega_2$'
---
## Definition

The space is the least ordinal $\omega_2$ of cardinality $\aleph_2$, viewed as the set of all smaller ordinals, with the
discrete topology, in which every subset is open.

## Description

It belongs to the [family of discrete spaces](../../families/discrete-spaces/index.md). Whether its cardinality
$\aleph_2$ is [less than $\mathfrak c$](cardinality-less-than-c.md) or
[less than $2^{\mathfrak c}$](cardinality-less-than-2-to-c.md) is independent of ZFC.
