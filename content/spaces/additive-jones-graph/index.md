---
name: Additive Jones graph excluding eligible linear relations
family: jones-graphs
hypothesis: [additive, excludes]
hypothesis_phrase: '$X$ is a rational vector subspace excluding every eligible linear relation'
witness:
  A: 'TopologyByExample.JonesGraph.unmatched'
witness_proofs:
  additive: 'TopologyByExample.JonesGraph.unmatched_linear'
  excludes: 'TopologyByExample.JonesGraph.unmatched_guarded'
example: 'a Jones graph built by adjoining rational multiples and excluding eligible linear relations'
example_name: an additive Jones graph failing countable dense homogeneity
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.JonesGraphStudy
forms:
  subject: an additive Jones graph excluding eligible linear relations
---
## Definition

Take a [Jones graph](../../families/jones-graphs/index.md) which is a
rational vector subspace and excludes every closed relation eligible
for the [linear construction](../../families/jones-graphs/results/construction.md).

## Description

The defining function is a
[discontinuous](../../families/jones-graphs/results/discontinuous.md)
[additive function](../../families/jones-graphs/results/function.md).
This [connected](../../families/jones-graphs/values/connected.md)
[topological group](../../families/jones-graphs/values/admits-topological-group-structure.md)
is [strongly two-homogeneous](../../families/jones-graphs/values/strongly-2-homogeneous.md).
Even so, [separated differences](../../families/jones-graphs/results/differences.md)
give an obstruction to
[countable dense homogeneity](../../families/jones-graphs/values/not-cdh-linear.md).
