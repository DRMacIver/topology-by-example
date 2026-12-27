---
name: Normal Moore spaces from finite matrices on $\aleph_1$ unseparated vertices
family: moore-graphs
hypothesis: [aleph-one, all-pairs, unseparated]
requires: [martins-axiom-aleph-one]
order: 3
witness:
  V: TopologyByExample.MooreGraphs.Branches.Labels
  A: TopologyByExample.MooreGraphs.Branches.exampleGraph
witness_proofs:
  aleph-one: TopologyByExample.MooreGraphs.Branches.size
  all-pairs: TopologyByExample.MooreGraphs.Branches.pairs required_pos_martins_2d_axiom_2d_aleph_2d_one
  unseparated: TopologyByExample.MooreGraphs.Branches.no_cutoffs
example: 'intersections of neighbourhoods at the tips of a branch space over a set of $\aleph_1$ binary sequences'
example_name: the graph of branch tips
construction: base
lean:
  module: TopologyByExample.Spaces.MooreGraphExamples
forms:
  subject: a normal Moore space from finite matrices on $\aleph_1$ unseparated vertices
---
## Definition

Use [finite matrices](../../families/moore-graphs/index.md) on
$\aleph_1$ labels. Require that every two disjoint sets of labels
have disjoint stars across them but no cutoff separates all the labels.

For example, take a fixed set $T$ of $\aleph_1$ binary sequences
and its [branch space](../../theorems/small-normal-extent.md).
At each tip choose a decreasing open local basis starting with a
neighbourhood whose closure misses all other tips.
[Record the intersections](../../theorems/moore-graph-recording.md)
of these neighbourhoods by isolated edges. The resulting graph is
[normal exactly when $T$ is a $Q$-set](../../theorems/moore-graph-branch-criterion.md).
[Martin's axiom at $\aleph_1$](../../axioms/martins-axiom-aleph-one.md)
[ensures this](../../theorems/moore-graph-normal-example.md).
The [continuum hypothesis](../../axioms/ch.md)
[prevents it](../../theorems/moore-graph-branches-ch.md).

## Description

These [perfectly normal](../../families/moore-graphs/values/perfectly-normal.md)
spaces have a [point-countable basis](../../families/moore-graphs/results/point-countable.md)
and are [metacompact](../../families/moore-graphs/values/metacompact.md).
They are [not collectionwise Hausdorff](../../families/moore-graphs/values/not-collectionwise-hausdorff.md)
and [not metrizable](../../families/moore-graphs/values/not-metrizable.md).
