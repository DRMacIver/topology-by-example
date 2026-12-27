---
name: 'Finitary permutation groups on sets of size $\mathfrak c$'
family: supported-permutations
hypothesis: [finitary, continuum]
hypothesis_phrase: '$G=\operatorname{Fin}(I)$ and $|I|=\mathfrak c$'
witness:
  d: 'TopologyByExample.PointwisePerm.finitary ℝ'
witness_proofs:
  finitary: TopologyByExample.PointwisePerm.finitary_case ℝ
  continuum: TopologyByExample.PointwisePerm.finite_reals
example: 'the real numbers with the discrete topology'
example_name: 'the finitary permutation group on the real numbers'
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a finitary permutation group on a set of size $\mathfrak c$'
---
## Definition

Take all [finitary permutations](../../families/supported-permutations/index.md)
of a discrete set $I$ of size $\mathfrak c$, with the pointwise
topology. For example, use the real numbers as the discrete set.

## Description

This is an [ultraparacompact](../../families/supported-permutations/values/ultraparacompact.md),
[realcompact](../../families/supported-permutations/values/finitary-realcompact.md)
and [meagre](../../families/supported-permutations/values/meagre.md)
[$W$-space](../../families/supported-permutations/values/w-space.md).
Its [$\pi$-character](../../families/supported-permutations/results/local-cardinals.md)
is $\mathfrak c$, yet it has a
[$\sigma$-disjoint $\pi$-base](../../families/supported-permutations/results/pi-base.md).
