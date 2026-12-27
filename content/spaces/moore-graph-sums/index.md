---
name: Moore spaces from countably infinite graphs with finite star differences
family: moore-graphs
hypothesis: [countable, infinite, finite-layers]
order: 1
witness:
  V: ℕ
  A: TopologyByExample.MooreGraphs.Sums.graph
witness_proofs:
  finite-layers: TopologyByExample.MooreGraphs.Sums.finiteLayers
example: 'one edge from $x$ to $y$ at level $x+y$ at both ends whenever $x<y$ in $\mathbb N$'
example_name: the graph of sums
construction: base
lean:
  module: TopologyByExample.Spaces.MooreGraphExamples
forms:
  subject: a Moore space from a countably infinite graph with finite star differences
---
## Definition

Use [finite matrices](../../families/moore-graphs/index.md) on a
countably infinite set of labels. At every vertex require a star
differing only finitely from each later star there.

For example, take $V=\mathbb N$ and for $x<y$ use the single edge
$(x,y,x+y,x+y)$. There are no other edges. At each vertex a later
star omits only edges for which the sum is below its cutoff.
Thus [all stars are compact](../../theorems/moore-graph-sum-stars.md).

## Description

These [countable](../../families/moore-graphs/values/countable.md)
spaces are [locally compact](../../families/moore-graphs/values/locally-compact.md)
and [metrizable](../../families/moore-graphs/values/metrizable.md).
Having infinitely many vertices, they are [not compact](../../families/moore-graphs/values/not-compact.md).
