---
name: 'The one-point space of the summable ideal'
aliases: ['Summable ideal space']
family: ideal-point-spaces
hypothesis: [harmonic]
witness:
  D: 'ℕ'
  I: 'TopologyByExample.IdealPoint.harmonic'
witness_proofs:
  harmonic: 'TopologyByExample.IdealPoint.System.Relabel.refl _'
example: 'the extension of $\mathbb N$ by a point with summable exceptions'
example_name: 'the one-point space of the summable ideal'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.IdealPointStudy
forms:
  subject: 'the one-point space of the summable ideal'
references:
  - source: uzcategui-aylwin-2019-ideals
    locator: 'Section 3, p. 4'
---
## Definition

Use the [ideal point construction](../../families/ideal-point-spaces/index.md) with
$D=\mathbb N$ and the ideal
$$
\mathcal I=\left\{A\subseteq\mathbb N:
\sum_{n\in A}\frac1{n+1}<\infty\right\}.
$$
Thus a neighbourhood of the new point contains all but a set
of finite harmonic weight. The ideal is proper by divergence of
the harmonic series. It is tall, since from any infinite set
one can choose distinct $n_k\ge 2^k$.

## Description

This countable space has [countable fan tightness](../../families/ideal-point-spaces/values/countable-fan-tightness.md)
and the [Reznichenko property](../../families/ideal-point-spaces/values/reznichenko.md), but
fails [countable strong fan tightness](../../families/ideal-point-spaces/values/not-countable-strong-fan-tightness.md)
and the [Pytkeev property](../../families/ideal-point-spaces/values/not-pytkeev.md).
It occurs as the [root and first level](../../families/ideal-point-spaces/results/filter-tree.md)
of the [tree of the summable ideal](../summable-filter-tree/index.md).
