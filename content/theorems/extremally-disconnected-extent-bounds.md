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

## Consequences

The *extent*, *cellularity* and *spread* of $X$ are the least infinite
cardinals $\kappa$ satisfying conditions 1, 2 and 4 respectively. The
*hereditary Lindelöf degree* is the least infinite $\kappa$ such that
every open cover of every subspace has a subcover of size at most
$\kappa$. This is the least infinite $\kappa$ satisfying condition 3.
Indeed, an open family covers its union, and a cover of a subspace by
relatively open sets consists of the traces of an open family in $X$.
Thus the four cardinals are equal for the spaces considered here.
