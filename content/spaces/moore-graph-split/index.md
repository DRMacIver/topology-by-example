---
name: Bipartite Moore spaces from finite matrices with inseparable sides and countable isolation on $\aleph_1$ labels
family: moore-graphs
hypothesis: [aleph-one, bipartite, countable-isolation, inseparable-sides]
order: 2
witness:
  V: TopologyByExample.OmegaOne ⊕ TopologyByExample.OmegaOne
  A: TopologyByExample.MooreGraphs.Coherent.graph.split
witness_proofs:
  aleph-one: TopologyByExample.MooreGraphs.Coherent.split_mk
  bipartite: TopologyByExample.MooreGraphs.Coherent.graph.split_bipartite
  countable-isolation: TopologyByExample.MooreGraphs.Coherent.split_isolates
  inseparable-sides: TopologyByExample.MooreGraphs.Coherent.sides
example: 'left and right copies of $\omega_1$ with levels from a coherent sequence of finite-to-one functions'
example_name: the split coherent graph
construction: base
lean:
  module: TopologyByExample.Spaces.MooreGraphExamples
forms:
  subject: a bipartite Moore space from finite matrices with inseparable sides and countable isolation on $\aleph_1$ labels
---
## Definition

Take a [bipartite graph](../../families/moore-graphs/index.md) on
$\aleph_1$ labels with two inseparable sides. Require that cutoffs
isolate each countable set of labels.

In the [split coherent graph](../../theorems/moore-graph-split-coherent.md)
take left and right copies of $\omega_1$. Choose
[coherent finite-to-one maps](../../theorems/coherent-finite-to-one-functions.md)
$c_\beta:\beta\to\mathbb N$. For each $\alpha<\beta$ use a single
edge from the left copy of $\alpha$ to the right copy of $\beta$,
at level $c_\beta(\alpha)$ at both ends. All edges are isolated and
the vertex neighbourhoods use tails of the levels.

## Description

These spaces are [pseudonormal](../../families/moore-graphs/values/pseudonormal.md)
but [not normal](../../families/moore-graphs/values/not-normal.md).
For any injective list of points indexed by $\omega_1$, each stationary
set of indices contains a [stationary separated subfamily](../../families/moore-graphs/results/stationary.md).
Yet the full closed discrete set of vertices has
[no disjoint expansion](../../families/moore-graphs/values/not-collectionwise-hausdorff.md).
