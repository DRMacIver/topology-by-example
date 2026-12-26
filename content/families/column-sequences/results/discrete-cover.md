---
name: 'A countable cover by closed discrete sets'
order: 6
status: lean
lean: TopologyByExample.ColumnSequences.Data.sigma_closed_discrete
---
## Statement

The space is the union of countably many closed discrete sets.

## Proof

Use the [set of tips](tips.md), one singleton for each point of
the [countable set](bottom.md) $Q$, and one set for each pair
$(n,m)$ consisting of the terms at height $m$ in column $n$.
Each such level is discrete since its points are isolated. It is
closed since the tips have tails starting beyond $n$ and the
column points have bands with cutoff $m$. $\blacksquare$
