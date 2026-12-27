---
name: 'Power of exponent $2^{\mathfrak c}$ of the real line'
aliases: ['$\mathbb R^{2^{\mathfrak c}}$']
family: noncompact-powers
hypothesis: [large, line, local]
hypothesis_phrase: '$|I|=2^{\mathfrak c}$ and $X$ is homeomorphic to $\mathbb R$'
order: 5
witness:
  I: 'TopologyByExample.WideDiscrete.Super'
  X: 'ℝ'
witness_proofs:
  large: 'TopologyByExample.WideDiscrete.mk_super'
  line: '⟨Homeomorph.refl _⟩'
example: 'the power of the real line indexed by the power set of the real line'
example_name: '$\mathbb R^{2^{\mathfrak c}}$'
construction: base
lean:
  module: TopologyByExample.Spaces.WideDiscreteExamples
forms:
  subject: 'the power of exponent $2^{\mathfrak c}$ of the real line'
---
## Definition

Take the [product](../../families/noncompact-powers/index.md)
of $2^{\mathfrak c}$ copies of the real line, for example with coordinates
indexed by the power set of the real line.

## Description

The power is [nonseparable](../../families/noncompact-powers/values/not-separable.md) but has
[density at most $\mathfrak c$](../../families/noncompact-powers/values/density-at-most-c.md).
It [fails the D-property](../../families/noncompact-powers/values/not-van-douwen-d-space.md).
It is a [topological vector space](../../families/noncompact-powers/values/real-tvs-topology.md)
and [strongly Choquet](../../families/noncompact-powers/values/strongly-choquet.md).
