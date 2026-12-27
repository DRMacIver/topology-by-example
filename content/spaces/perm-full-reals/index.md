---
name: 'Full symmetric groups on sets of size $\mathfrak c$'
family: supported-permutations
hypothesis: [full, continuum]
hypothesis_phrase: '$G=\operatorname{Sym}(I)$ and $|I|=\mathfrak c$'
witness:
  d: 'TopologyByExample.PointwisePerm.symmetric ℝ'
witness_proofs:
  full: TopologyByExample.PointwisePerm.symmetric_case ℝ
  continuum: TopologyByExample.PointwisePerm.full_reals
example: 'the real numbers with the discrete topology'
example_name: 'the full symmetric group on the real numbers'
order: 5
construction: base
lean:
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a full symmetric group on a set of size $\mathfrak c$'
---
## Definition

Give the [full symmetric group](../../families/supported-permutations/index.md)
on a discrete set $I$ of size $\mathfrak c$ the pointwise topology.
For example, take all permutations of the discrete set of real numbers.

## Description

The group is [realcompact](../../families/supported-permutations/values/full-realcompact.md)
and [strongly Choquet](../../families/supported-permutations/values/strongly-choquet.md).
It [fails normality](../../families/supported-permutations/values/full-not-normal.md)
and the [meta-Lindelöf property](../../families/supported-permutations/values/full-not-meta.md).
Its [tightness](../../families/supported-permutations/results/full-tightness.md) equals
$\mathfrak c$ even though it has a
[point-countable $\pi$-base](../../families/supported-permutations/results/pi-base.md).
Two permutations suffice to make the
[common centralizer trivial](../../families/supported-permutations/results/centralizer-discrete.md).
