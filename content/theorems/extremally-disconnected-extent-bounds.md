---
name: 'Extent, cellularity, spread and hereditary Lindelöf degree'
kind: general
concerns:
  properties: [countable-extent, countable-chain-condition, hereditarily-lindelof, countable-spread, extremally-disconnected, t1, para-lindelof]
status: lean
lean: TopologyByExample.ExtremalExtent.bounds
---
## Statement

Let $X$ be [T₁](../properties/t1.md) and
[extremally disconnected](../properties/extremally-disconnected.md).
Suppose each open subspace is [para-Lindelöf](../properties/para-lindelof.md).
For any infinite cardinal $\kappa$ the following are equivalent.

1. Every closed discrete subset of $X$ has size at most $\kappa$.
2. Every pairwise disjoint family of nonempty open sets in $X$ has size at most $\kappa$.
3. Every family of open sets in $X$ has a subfamily of size at most $\kappa$ with the same union.
4. Every discrete subset of $X$ has size at most $\kappa$.

Condition 3 means that each subspace has Lindelöf degree at most
$\kappa$. An open family covers its union, and a cover of any
subspace can be lifted to an open family in $X$.

## Proof

Each open subspace is
[meta-Lindelöf](para-lindelof-implies-meta-lindelof.md).
The first implication therefore follows by
[choosing a closed discrete subset](extremally-disconnected-cellular-families.md)
from any uncountable disjoint open family.

The second implication follows from the
[subcover bound](para-lindelof-cellular-subcover.md) since
$\kappa\cdot\aleph_0=\kappa$.

For the third, take a discrete subset $D$ and for each $x\in D$
choose an open set $U_x$ meeting $D$ exactly at $x$. A subfamily
with the same union must retain all $U_x$. Thus $|D|\leq\kappa$.
The last condition immediately gives the first. $\blacksquare$
