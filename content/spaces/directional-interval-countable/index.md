---
name: Countable power of the directional interval with at least two factors
aliases: [Directional interval square]
family: directional-interval-powers
hypothesis: [many, countable]
hypothesis_phrase: '$2\le |I|\le\aleph_0$'
order: 2
witness:
  ι: 'Fin 2'
example: a two-element index set
example_name: the directional interval square
construction: base
lean:
  module: TopologyByExample.Spaces.DirectionalIntervalExamples
forms:
  subject: a countable power of the directional interval with at least two factors
---
## Definition

Take a [power of the directional interval](../../families/directional-interval-powers/index.md)
on a countable index set with at least two elements, for example the
square $D^2$.

## Description

The power is [first countable](../../families/directional-interval-powers/values/first-countable.md)
and [locally arc connected](../../families/directional-interval-powers/values/locally-arc-connected.md).
Two coordinates suffice both for
[constructing arcs](../../families/directional-interval-powers/results/two-coordinates.md)
and for [embedding an uncountable discrete set](../../families/directional-interval-powers/values/uncountable-spread.md).
