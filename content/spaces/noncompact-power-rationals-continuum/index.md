---
name: 'Continuum power of the rationals'
aliases: ['$\mathbb Q^{\mathfrak c}$']
family: noncompact-powers
hypothesis: [continuum, rational, zero]
hypothesis_phrase: '$|I|=\mathfrak c$ and $X$ is homeomorphic to $\mathbb Q$'
order: 4
witness:
  I: 'ℝ'
  X: 'ℚ'
witness_proofs:
  continuum: 'Cardinal.mk_real'
  rational: '⟨Homeomorph.refl _⟩'
  zero: 'TopologyByExample.WideDiscrete.rational_zero'
example: 'the power of the rationals indexed by the real line'
example_name: '$\mathbb Q^{\mathfrak c}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the continuum power of the rationals'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $\mathfrak c$ copies of the rationals, for example with coordinates
indexed by the real line.

## Description

This power is [separable](../../families/noncompact-powers/values/separable.md) but
[fails the D-property](../../families/noncompact-powers/values/not-van-douwen-d-space.md).
It is [strongly zero-dimensional](../../families/noncompact-powers/values/strongly-zero-dimensional.md)
and [fails the Baire property](../../families/noncompact-powers/values/not-baire.md).
