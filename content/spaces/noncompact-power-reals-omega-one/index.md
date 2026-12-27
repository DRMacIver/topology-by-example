---
name: 'First uncountable power of the real line'
aliases: ['$\mathbb R^{\omega_1}$']
family: noncompact-powers
hypothesis: [first, line, local]
hypothesis_phrase: '$|I|=\aleph_1$ and $X$ is homeomorphic to $\mathbb R$'
order: 1
witness:
  I: 'TopologyByExample.WideDiscrete.First'
  X: 'ℝ'
witness_proofs:
  first: 'TopologyByExample.WideDiscrete.mk_first'
  line: '⟨Homeomorph.refl _⟩'
example: 'the power of the real line indexed by the countable ordinals'
example_name: '$\mathbb R^{\omega_1}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the first uncountable power of the real line'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $\aleph_1$ copies of the real line, for example with coordinates
indexed by the countable ordinals.

## Description

This power is [separable](../../families/noncompact-powers/values/separable.md).
It contains a [copy of $\beta\mathbb N$](contains-beta-nat.md)
precisely under the continuum hypothesis. Its
[$\alpha$-properties](alpha-4.md) depend on the bounding number.
It is a [topological vector space](../../families/noncompact-powers/values/real-tvs-topology.md)
and [strongly Choquet](../../families/noncompact-powers/values/strongly-choquet.md).
Under the continuum hypothesis it
[is not a D-space](../../families/noncompact-powers/results/under-ch.md).
