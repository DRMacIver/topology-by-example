---
name: 'Power of exponent $2^{\mathfrak c}$ of the rationals'
aliases: ['$\mathbb Q^{2^{\mathfrak c}}$']
family: noncompact-powers
hypothesis: [large, rational, zero]
hypothesis_phrase: '$|I|=2^{\mathfrak c}$ and $X$ is homeomorphic to $\mathbb Q$'
order: 6
witness:
  I: 'TopologyByExample.WideDiscrete.Super'
  X: 'ℚ'
witness_proofs:
  large: 'TopologyByExample.WideDiscrete.mk_super'
  rational: '⟨Homeomorph.refl _⟩'
  zero: 'TopologyByExample.WideDiscrete.rational_zero'
example: 'the power of the rationals indexed by the power set of the real line'
example_name: '$\mathbb Q^{2^{\mathfrak c}}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the power of exponent $2^{\mathfrak c}$ of the rationals'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $2^{\mathfrak c}$ copies of the rationals, for example with coordinates
indexed by the power set of the real line.

## Description

The power is [nonseparable](../../families/noncompact-powers/values/not-separable.md) but has
[density at most $\mathfrak c$](../../families/noncompact-powers/values/density-at-most-c.md).
It [fails the D-property](../../families/noncompact-powers/values/not-van-douwen-d-space.md).
It is [strongly zero-dimensional](../../families/noncompact-powers/values/strongly-zero-dimensional.md)
and [fails the Baire property](../../families/noncompact-powers/values/not-baire.md).
