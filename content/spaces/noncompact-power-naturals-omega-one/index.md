---
name: 'First uncountable power of the discrete naturals'
aliases: ['$\mathbb N^{\omega_1}$']
family: noncompact-powers
hypothesis: [first, discrete, zero, local]
hypothesis_phrase: '$|I|=\aleph_1$ and $X$ is homeomorphic to $\mathbb N$'
order: 2
witness:
  I: 'TopologyByExample.WideDiscrete.First'
  X: 'ℕ'
witness_proofs:
  first: 'TopologyByExample.WideDiscrete.mk_first'
  discrete: '⟨Homeomorph.refl _⟩'
example: 'the power of the discrete naturals indexed by the countable ordinals'
example_name: '$\mathbb N^{\omega_1}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the first uncountable power of the discrete naturals'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $\aleph_1$ copies of the discrete naturals, for example with coordinates
indexed by the countable ordinals.

## Description

This power is [separable](../../families/noncompact-powers/values/separable.md).
It contains a [copy of $\beta\mathbb N$](contains-beta-nat.md)
precisely under the continuum hypothesis. Its
[$\alpha$-properties](alpha-4.md) depend on the bounding number.
It is [strongly zero-dimensional](../../families/noncompact-powers/values/strongly-zero-dimensional.md)
and [strongly Choquet](../../families/noncompact-powers/values/strongly-choquet.md).
It [fails the D-property](../../families/noncompact-powers/values/not-van-douwen-d-space.md).
