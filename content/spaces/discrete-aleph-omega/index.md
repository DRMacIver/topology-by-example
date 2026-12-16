---
name: Discrete $\aleph_\omega$
aliases: []
family: discrete-spaces
hypothesis:
- uncountable
hypothesis_phrase: $X$ is uncountable
order: 7
witness:
  X: TopologyByExample.DiscreteAlephOmega.Space
witness_proofs:
  uncountable: TopologyByExample.DiscreteAlephOmega.uncountable
example: the least ordinal of cardinality $\aleph_\omega$
example_name: discrete $\aleph_\omega$
construction: base
lean:
  module: TopologyByExample.Spaces.OrderAndOrdinal.Bundle13
forms:
  subject: discrete $\aleph_\omega$
---
## Definition

Give the least ordinal of cardinality $\aleph_\omega$ the discrete topology.

## Description

The [cardinality](results/cardinality.md) of this space is the supremum of the
strictly increasing sequence $\aleph_0,\aleph_1,\ldots$. Its countable
cofinality [rules out equality](results/cofinality.md) with $2^{\mathfrak c}$.
Consequently, if $\mathfrak c<\aleph_\omega\le 2^{\mathfrak c}$, the space has
cardinality strictly between the two powers of two.
