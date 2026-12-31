---
name: 'A directed intersection of nonempty subcontinua'
kind: general
concerns:
  properties: [compact, connected, continuum-space, t2]
status: lean
lean: TopologyByExample.PlanarLipschitz.connected_intersection
---
## Statement

Let $K$ be a [compact](../properties/compact.md) subset of a
[Hausdorff](../properties/t2.md) space. Let $(S_i)_{i\in I}$ be a
nonempty family of nonempty [continua](../properties/continuum-space.md)
contained in $K$. Suppose that for every $i,j\in I$ there is
$k\in I$ with $S_k\subseteq S_i\cap S_j$. Then $\bigcap_i S_i$ is
nonempty and [connected](../properties/connected.md).

## Proof

Each $S_i$ is closed. By induction, every nonempty finite
subfamily has intersection containing some $S_k$. Thus compactness
gives a point of $S=\bigcap_i S_i$.

If $S$ had a separation into two nonempty pieces, both pieces would
be compact, so there would be disjoint open sets $U,V$ containing
them. Some $S_i$ is contained in $U\cup V$. Otherwise the closed
subsets $S_i\setminus(U\cup V)$ of $K$ would have the finite
intersection property, giving a point of $S$ outside $U\cup V$.
But this $S_i$ meets both $U$ and $V$ since it contains $S$, a
contradiction. $\blacksquare$
