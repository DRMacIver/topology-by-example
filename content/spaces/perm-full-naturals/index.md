---
name: 'Full symmetric groups on countable sets'
family: supported-permutations
hypothesis: [full, countable]
hypothesis_phrase: '$G=\operatorname{Sym}(I)$ and $I$ is countable'
witness:
  d: 'TopologyByExample.PointwisePerm.symmetric ℕ'
witness_proofs:
  full: TopologyByExample.PointwisePerm.symmetric_case ℕ
  countable: TopologyByExample.PointwisePerm.full_naturals
example: 'the natural numbers with the discrete topology'
example_name: 'the full symmetric group on the natural numbers'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a full symmetric group on a countably infinite set'
---
## Definition

Give the [full symmetric group](../../families/supported-permutations/index.md)
on a countably infinite discrete set $I$ the pointwise topology.
For example, take all permutations of $\mathbb N$.

## Description

This is a [Polish group](../../families/supported-permutations/values/polish.md)
of [cardinality $\mathfrak c$](../../families/supported-permutations/values/countable-full.md).
Its [centralizer topology](../../families/supported-permutations/results/centralizer-discrete.md)
is discrete. The pointwise topology admits an
[injective convergent sequence](../../families/supported-permutations/values/sequence.md).
