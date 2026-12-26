---
name: 'Power of the directional interval on continuum many coordinates'
family: directional-interval-powers
hypothesis: [continuum]
order: 4
witness:
  ι: ℝ
witness_proofs:
  continuum: Cardinal.mk_real
example: 'the real line as index set'
example_name: 'the directional interval power indexed by the reals'
construction: base
lean:
  module: TopologyByExample.Spaces.DirectionalIntervalExamples
forms:
  subject: a power of the directional interval on continuum many coordinates
---
## Definition

Take a [power of the directional interval](../../families/directional-interval-powers/index.md)
on an index set of cardinality $\mathfrak c$, for example $D^{\mathbb R}$.

## Description

This [separable](../../families/directional-interval-powers/values/separable.md)
space has a [basis of compact open sets](../../families/directional-interval-powers/values/compact-open-basis.md)
and is [locally arc connected](../../families/directional-interval-powers/values/locally-arc-connected.md)
but [fails the Fréchet–Urysohn property](../../families/directional-interval-powers/values/not-frechet.md).
It is [compact](../../families/directional-interval-powers/values/compact.md)
and [not sequentially compact](../../families/directional-interval-powers/values/not-sequentially-compact.md).
