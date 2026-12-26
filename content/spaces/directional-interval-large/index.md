---
name: 'Power of the directional interval on at least $2^{\mathfrak c}$ coordinates'
family: directional-interval-powers
hypothesis: [large]
order: 5
witness:
  ι: 'Set ℝ'
witness_proofs:
  large: TopologyByExample.DirectionalInterval.large_index
example: the power set of the real line as index set
example_name: the directional interval power indexed by sets of reals
construction: base
lean:
  module: TopologyByExample.Spaces.DirectionalIntervalExamples
forms:
  subject: 'a power of the directional interval on at least $2^{\mathfrak c}$ coordinates'
---
## Definition

Take a [power of the directional interval](../../families/directional-interval-powers/index.md)
on an index set of cardinality at least $2^{\mathfrak c}$, for example
the power set of $\mathbb R$.

## Description

The power has [cardinality above $2^{\mathfrak c}$](../../families/directional-interval-powers/values/larger-than-2-to-c.md)
and is [nonseparable](../../families/directional-interval-powers/values/not-separable.md).
It still satisfies the [countable chain condition](../../families/directional-interval-powers/values/ccc.md)
and is [Baire](../../families/directional-interval-powers/values/baire.md).
