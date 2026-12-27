---
name: 'The graph of branch tips when the power set of the first uncountable cardinal exceeds the continuum'
kind: general
concerns:
  properties: [normal]
status: lean
lean: TopologyByExample.MooreGraphs.Branches.not_normal_of_gap
---
## Statement

Fix a set $T$ of $\aleph_1$ binary sequences.
If $\mathfrak c<2^{\aleph_1}$, the
[graph of its tips](moore-graph-branch-criterion.md) fails to be normal.

## Proof

Cantor space has a countable basis, so it has at most
$\mathfrak c$ closed sets. There are at most
$\mathfrak c^{\aleph_0}=\mathfrak c$ sequences of closed
sets and hence at most $\mathfrak c$ relative $F_\sigma$
sets in $T$. Since $T$ has $2^{\aleph_1}$ subsets, it
fails the [$Q$-set criterion](moore-graph-branch-criterion.md). $\blacksquare$
