---
name: Countable dense homogeneous Jones group
family: jones-graphs
requires: [ch]
hypothesis: [additive, cdh]
hypothesis_phrase: '$X$ is a countable dense homogeneous rational vector subspace'
witness:
  A: 'TopologyByExample.JonesAdditive.witness required_pos_ch'
witness_proofs:
  additive: 'TopologyByExample.JonesAdditive.linear required_pos_ch'
  cdh: 'TopologyByExample.JonesAdditive.cdh required_pos_ch'
example: 'a Jones graph built under CH using solvable systems of affine equations for the heights'
example_name: a countable dense homogeneous Jones group
order: 4
construction: base
lean:
  module: TopologyByExample.Spaces.JonesAdditiveWitness
forms:
  subject: a countable dense homogeneous Jones group
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Fitzpatrick and Zhou, Chapter 15, §3, pp. 254–255'
    note: 'The question of countable dense homogeneity for Jones groups.'
---
## Definition

A *Jones group* is the connected graph of a discontinuous additive function
$\mathbb R\to\mathbb R$, with addition from the plane. Take a [Jones graph](../../families/jones-graphs/index.md) which is
a rational vector subspace of the plane and on which every pair
of countable dense sets can be matched by a self-homeomorphism.
The [construction by graph equations](../../families/jones-graphs/results/additive-cdh.md)
gives such a graph under [CH](../../axioms/ch.md).

## Description

This is the [connected](../../families/jones-graphs/values/connected.md)
graph of a [discontinuous](../../families/jones-graphs/results/discontinuous.md)
[additive function](../../families/jones-graphs/results/function.md).
It is a [metrizable](../../families/jones-graphs/values/metrizable.md)
[topological group](../../families/jones-graphs/values/admits-topological-group-structure.md).
It is both [strongly $2$-homogeneous](../../families/jones-graphs/values/strongly-2-homogeneous.md)
and [countable dense homogeneous](../../families/jones-graphs/values/countable-dense-homogeneous.md),
yet [fails strong local homogeneity](../../families/jones-graphs/values/strongly-locally-homogeneous.md).
[Inversion on its homeomorphism group is discontinuous](../../families/jones-graphs/results/inverse-evaluation.md)
in the compact-open topology.

Another [additive Jones graph](../additive-jones-graph/index.md)
[fails countable dense homogeneity](../../families/jones-graphs/values/not-cdh-linear.md).
