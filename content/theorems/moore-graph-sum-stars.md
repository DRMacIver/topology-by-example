---
name: 'Compact stars in the graph of sums'
kind: general
concerns:
  properties: [compact, locally-compact]
status: lean
lean: TopologyByExample.MooreGraphs.Sums.compact_star
---
## Statement

In the [graph of sums](../spaces/moore-graph-sums/index.md),
every star is compact.

## Proof

A star at $x$ loses only finitely many edges as its threshold
increases to $n$. Each lost edge has an opposite label $y$
with $x+y<n$, and each such label gives at most one edge.
Apply the [criterion for compact stars](../families/moore-graphs/results/compact-stars.md). $\blacksquare$
