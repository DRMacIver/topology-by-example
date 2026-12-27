---
name: Uncountably many lines with two cofinite points
family: cofinite-line-sums
hypothesis: [uncountable]
hypothesis_phrase: '$D$ is uncountable'
order: 2
witness: {D: 'WithDiscreteTopology ℝ'}
witness_proofs:
  uncountable: '⟨TopologyByExample.DiscreteReals.not_countable⟩'
example: 'the discrete space of real numbers'
example_name: 'two cofinite points over the sum of lines indexed by $\mathbb R$'
construction: base
lean:
  module: TopologyByExample.Spaces.DiscreteReals
forms:
  subject: a sum of uncountably many lines with two cofinite points
---
## Definition

Take the [sum of lines with two cofinite points](../../families/cofinite-line-sums/index.md) for an uncountable discrete index space $D$, for example the [real numbers with the discrete topology](../discrete-reals/index.md).

## Description

The lines form an [uncountable family of disjoint nonempty open sets](../../families/cofinite-line-sums/values/not-countable-chain-condition.md). [No countable set](../../families/cofinite-line-sums/values/no-countable-dispersion-set.md) meets every nontrivial connected subset. Yet the space is [compact](../../families/cofinite-line-sums/values/compact.md) and [injectively path connected](../../families/cofinite-line-sums/values/injectively-path-connected.md).
