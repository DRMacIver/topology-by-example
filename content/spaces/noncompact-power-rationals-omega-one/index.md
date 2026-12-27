---
name: 'First uncountable power of the rationals'
aliases: ['$\mathbb Q^{\omega_1}$']
family: noncompact-powers
hypothesis: [first, rational, zero]
hypothesis_phrase: '$|I|=\aleph_1$ and $X$ is homeomorphic to $\mathbb Q$'
order: 3
witness:
  I: 'TopologyByExample.WideDiscrete.First'
  X: 'ℚ'
witness_proofs:
  first: 'TopologyByExample.WideDiscrete.mk_first'
  rational: '⟨Homeomorph.refl _⟩'
  zero: 'TopologyByExample.WideDiscrete.rational_zero'
example: 'the power of the rationals indexed by the countable ordinals'
example_name: '$\mathbb Q^{\omega_1}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the first uncountable power of the rationals'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $\aleph_1$ copies of the rationals, for example with coordinates
indexed by the countable ordinals.

## Description

This power is [separable](../../families/noncompact-powers/values/separable.md).
It contains a [copy of $\beta\mathbb N$](contains-beta-nat.md)
precisely under the continuum hypothesis. Its
[$\alpha$-properties](alpha-4.md) depend on the bounding number.
It is [strongly zero-dimensional](../../families/noncompact-powers/values/strongly-zero-dimensional.md)
and [fails the Baire property](../../families/noncompact-powers/values/not-baire.md).
It [fails the D-property](../../families/noncompact-powers/values/not-van-douwen-d-space.md).
