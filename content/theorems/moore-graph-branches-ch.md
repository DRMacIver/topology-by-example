---
name: 'The graph of branch tips under the continuum hypothesis'
kind: general
concerns:
  properties: [normal]
axioms: [ch]
status: lean
lean: TopologyByExample.MooreGraphs.Branches.not_normal_of_ch
---
## Statement

Under the [continuum hypothesis](../axioms/ch.md) there is a set of
$\aleph_1$ binary sequences whose
[graph of branch tips](moore-graph-branch-criterion.md) is not normal.

## Proof

Cantor’s theorem gives $\mathfrak c=\aleph_1<2^{\aleph_1}$.
Apply the [cardinality obstruction](moore-graph-branches-gap.md). $\blacksquare$
