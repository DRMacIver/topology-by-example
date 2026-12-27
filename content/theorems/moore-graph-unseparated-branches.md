---
name: 'Uncountably many branch tips cannot all be separated'
kind: general
concerns:
  properties: [collectionwise-hausdorff]
status: lean
lean: TopologyByExample.MooreGraphs.Branches.unseparated
---
## Statement

For uncountable $T\subseteq 2^\mathbb N$ no cutoff separates
the full vertex set of the [graph of branch tips](moore-graph-branch-criterion.md).

## Proof

The countably many finite strings are dense in the branch
space, so any family of disjoint nonempty open sets is
countable. Consequently the tips have no disjoint expansion
there. Apply the [recording criterion](moore-graph-recording.md). $\blacksquare$
