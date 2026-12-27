---
name: 'Finitary permutation groups on countable sets'
family: supported-permutations
hypothesis: [finitary, countable]
hypothesis_phrase: '$G=\operatorname{Fin}(I)$ and $I$ is countable'
witness:
  d: 'TopologyByExample.PointwisePerm.finitary ℕ'
witness_proofs:
  finitary: TopologyByExample.PointwisePerm.finitary_case ℕ
  countable: TopologyByExample.PointwisePerm.finite_naturals
example: 'the natural numbers with the discrete topology'
example_name: 'the finitary permutation group on the natural numbers'
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a finitary permutation group on a countably infinite set'
---
## Definition

Take all [finitary permutations](../../families/supported-permutations/index.md)
of a countably infinite discrete set $I$ with the pointwise
topology. For example, take the permutations of $\mathbb N$
fixing all but finitely many integers.

## Description

The group is [countable](../../families/supported-permutations/values/countable.md)
and [metrizable](../../families/supported-permutations/results/countability.md).
It is [meagre](../../families/supported-permutations/values/meagre.md) and
[fails Čech-completeness](../../families/supported-permutations/values/finitary-not-cech.md).
Its [centralizer topology](../../families/supported-permutations/results/centralizer-topology.md)
is the pointwise topology.
