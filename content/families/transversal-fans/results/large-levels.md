---
name: 'Nodes near a tip'
order: 5
when: [full]
status: lean
lean: TopologyByExample.TransversalFans.Data.Full.rank_lower
---
## Statement

For every branch $x$ and every $n$ the basic neighbourhood
$U(x,n)$ contains at least $\mathfrak c$ nodes of level $n$.

## Proof

Fix a symbol different from $x(n)$. Let $y$ agree with $x$
below $n$ and take the chosen symbol at $n$. Vary the tail
after $n$ over all binary sequences on these two symbols.
By fullness each $y$ shares a node with $x$, necessarily at
level $n$. A partial transversal at that level contains at most
one of these $y$ since all have the same symbol at $n$. $\blacksquare$
