---
name: Rigid Jones graph
family: jones-graphs
hypothesis: [rigid]
witness:
  A: 'TopologyByExample.JonesGraph.rigid'
witness_proofs:
  rigid: 'TopologyByExample.JonesGraph.rigid_spec'
example: 'a Jones graph excluding every closed relation with pairs of distinct first coordinates outside every small set'
example_name: a rigid Jones graph
order: 1
construction: base
lean:
  module: TopologyByExample.Spaces.JonesGraphStudy
forms:
  subject: a rigid Jones graph
---
## Definition

Take a [Jones graph](../../families/jones-graphs/index.md) on which
the only self-homeomorphism is the identity.
The [rigid construction](../../families/jones-graphs/results/rigid.md)
gives such a graph by excluding closed relations.

## Description

This [connected](../../families/jones-graphs/values/connected.md)
[metrizable](../../families/jones-graphs/values/metrizable.md) space
is [Baire](../../families/jones-graphs/values/baire.md).
It has [countable dense sets](../../families/jones-graphs/values/separable.md)
that [cannot be matched by homeomorphisms](../../families/jones-graphs/values/not-cdh-rigid.md).
