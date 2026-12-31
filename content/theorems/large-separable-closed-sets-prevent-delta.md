---
name: 'An uncountable space of size at most $\mathfrak c$ is not a $\Delta$-space if each uncountable closed subset contains a closed separable subspace of size $\mathfrak c$'
kind: general
concerns:
  properties: [delta-set-space, cardinality-c, separable]
status: lean
lean: TopologyByExample.BoundaryGerms.Coordinates.no_delta
---
## Statement

Suppose $\aleph_0<|X|\le\mathfrak c$ and each uncountable closed
subset of $X$ contains a closed [separable](../properties/separable.md) subspace of size
$\mathfrak c$. Then $X$ fails the
[$\Delta$ property](../properties/delta-set-space.md).

## Proof

There are at most $\mathfrak c$ sequences of points of $X$.
For each sequence whose range has closure of size $\mathfrak c$
and each natural number $n$, choose a point in that closure.
Make the choices pairwise distinct by well-ordering the requests
in order type at most the initial ordinal of $\mathfrak c$.
Give the chosen point colour $n$ and all remaining points
colour zero. Every uncountable closed set contains every colour.

Let $H_n$ consist of points of colour greater than $n$.
These sets decrease to the empty set. Any open set $V_n$
containing $H_n$ has countable complement, since the complement
is closed and misses colour $n+1$. Thus $\bigcap_n V_n$
cannot be empty. $\blacksquare$
