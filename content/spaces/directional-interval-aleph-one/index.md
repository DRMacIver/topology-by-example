---
name: 'Power of the directional interval on $\aleph_1$ coordinates'
family: directional-interval-powers
hypothesis: [aleph-one]
order: 3
witness:
  ι: TopologyByExample.DirectionalInterval.FirstUncountable
witness_proofs:
  aleph-one: TopologyByExample.DirectionalInterval.mk_firstUncountable
example: 'an index set of cardinality $\aleph_1$'
example_name: 'the $\aleph_1$-st power of the directional interval'
construction: base
lean:
  module: TopologyByExample.Spaces.DirectionalIntervalExamples
forms:
  subject: 'a power of the directional interval on $\aleph_1$ coordinates'
---
## Definition

Take a [power of the directional interval](../../families/directional-interval-powers/index.md)
on an index set of the first uncountable cardinality $\aleph_1$.

## Description

This power is [separable](../../families/directional-interval-powers/values/separable.md)
and [nonsequential](../../families/directional-interval-powers/values/not-sequential.md).
Its [sequential compactness](sequentially-compact.md) depends on
the splitting number.
