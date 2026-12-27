---
name: Degree-zero homology bounds disjoint open families in extremally disconnected spaces
kind: general
concerns:
  properties: [extremally-disconnected, countable-chain-condition, finitely-generated-homology, euler-characteristic-zero]
status: lean
lean: TopologyByExample.DegreeZeroHomology.finite_of_finiteH0
---
## Statement

Let $X$ be [extremally disconnected](../properties/extremally-disconnected.md).
If $H_0(X;R)$ is finitely generated over a nonzero commutative ring $R$,
every family of pairwise disjoint nonempty open subsets of $X$ is finite.

## Proof

The module $H_0(X;R)$ is free on the path components. Only finitely
many basis elements can occur in a finite generating set, so $X$ has
finitely many path components and hence finitely many connected components.

Suppose a connected component meets two disjoint open sets $U$ and $V$.
The closure of $U$ is clopen and misses $V$. It cuts the component
into two nonempty relatively clopen sets, a contradiction.
Thus distinct members of the family require distinct components.
$\blacksquare$
