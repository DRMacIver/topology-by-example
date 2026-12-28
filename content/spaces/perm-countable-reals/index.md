---
name: 'Countably supported permutations on sets of size $\mathfrak c$'
family: supported-permutations
hypothesis: [supported, contains, continuum]
hypothesis_phrase: '$G=\operatorname{Count}(I)$ and $|I|=\mathfrak c$'
witness:
  d: 'TopologyByExample.PointwisePerm.restricted ℝ'
witness_proofs:
  supported: TopologyByExample.PointwisePerm.restricted_case ℝ
  contains: TopologyByExample.PointwisePerm.restricted_contains ℝ
  continuum: TopologyByExample.PointwisePerm.restricted_reals
example: 'the real numbers with the discrete topology'
example_name: 'the countably supported permutation group on the real numbers'
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a countably supported permutation group on a set of size $\mathfrak c$'
---
## Definition

Take all [countably supported permutations](../../families/supported-permutations/index.md)
of a discrete set $I$ of size $\mathfrak c$, with the pointwise
topology. For example, use the real numbers with the discrete
topology.

## Description

The group is [strongly Choquet](../../families/supported-permutations/values/strongly-choquet.md)
and a [$W$-space](../../families/supported-permutations/values/w-space.md).
It is [collectionwise normal](../../families/supported-permutations/values/collectionwise-normal.md),
[ultranormal](../../families/supported-permutations/values/ultranormal.md)
and [countably paracompact](../../families/supported-permutations/values/countably-paracompact.md).
A [closed countably compact subspace](../../families/supported-permutations/results/obstruction.md)
rules out [paracompactness](../../families/supported-permutations/values/not-paracompact.md)
and [Dieudonné completeness](../../families/supported-permutations/values/not-dieudonne.md).
