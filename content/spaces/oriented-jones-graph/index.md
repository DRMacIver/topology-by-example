---
name: Countable dense homogeneous Jones graph with only increasing symmetries
family: jones-graphs
requires: [ch]
hypothesis: [cdh, oriented]
hypothesis_phrase: '$X$ is countable dense homogeneous and every self-homeomorphism preserves the horizontal order'
witness:
  A: 'TopologyByExample.JonesGraph.increasing required_pos_ch'
witness_proofs:
  cdh: 'TopologyByExample.JonesGraph.increasing_cdh required_pos_ch'
  oriented: 'TopologyByExample.JonesGraph.increasing_oriented required_pos_ch'
example: 'a Jones graph built under CH by matching countable dense sets and excluding decreasing relations'
example_name: a countable dense homogeneous Jones graph with no order reversals
order: 3
construction: base
lean:
  module: TopologyByExample.Spaces.JonesGraphStudy
forms:
  subject: a countable dense homogeneous Jones graph with only increasing symmetries
---
## Definition

Take a [Jones graph](../../families/jones-graphs/index.md) on which any
two countable dense sets can be carried to one another by a
self-homeomorphism and every self-homeomorphism preserves the
horizontal order. Under [CH](../../axioms/ch.md) there is such a graph
by the [matching construction](../../families/jones-graphs/results/increasing.md).

## Description

This space is [separable](../../families/jones-graphs/values/separable.md),
[metrizable](../../families/jones-graphs/values/metrizable.md) and
[connected](../../families/jones-graphs/values/connected.md).
It is [countable dense homogeneous](../../families/jones-graphs/values/countable-dense-homogeneous.md)
but [fails strong two-homogeneity](../../families/jones-graphs/values/not-strongly-2-homogeneous.md).
In fact [no two distinct points can be exchanged](../../families/jones-graphs/results/no-swap.md).
Every point [disconnects the space](../../families/jones-graphs/values/cut-point-space.md)
when removed.
