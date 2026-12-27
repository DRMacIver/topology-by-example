---
name: 'Closed copies beyond Cantor refinements'
order: 10
status: lean
lean: TopologyByExample.RankedTrace.extend
---
## Statement

Every space $Z$ admitting a continuous injection into $B$ embeds as
a closed subspace of some $L(r)$ with $r$ continuous.

## Proof

Given such an injection $f$, form the topological sum of $Z$ and
the subspace $B\setminus f[Z]$. The injection and the inclusion
together define a continuous bijection $r$ from the sum to $B$.
Apply the [closed embedding](embedding.md) to the sum and restrict
to its closed summand $Z$. $\blacksquare$
