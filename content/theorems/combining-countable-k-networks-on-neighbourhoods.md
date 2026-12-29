---
name: 'Combining countable $k$-networks on neighbourhoods'
kind: general
concerns:
  properties: [locally-countable-k-network, countable-k-network, sequentially-compact]
status: lean
lean: TopologyByExample.IsKNetwork.of_countable_neighbourhoods
---
## Statement

Let $\mathcal C$ be a family of subspaces of $X$ whose interiors
cover $X$. Suppose each $S\in\mathcal C$ has a
[countable $k$-network](../properties/countable-k-network.md)
$\mathcal N_S$. Then $\bigcup_{S\in\mathcal C}\mathcal N_S$,
regarded as a family of subsets of $X$, is a $k$-network for $X$.

## Proof

Suppose $K$ is compact and $K\subseteq U$ with $U$ open. Choose
finitely many members of $\mathcal C$ whose interiors cover $K$,
and let $\mathcal N$ be the union of their $k$-networks.

The traces of $\mathcal N$ on $K$ form a countable network for $K$.
Indeed, given $x\in K$ and an open set $W$ containing $x$, take a
chosen $S$ with $x\in\operatorname{int} S$. Apply the $k$-network
property to $\{x\}\subseteq W\cap S$ in $S$ to get a member
containing $x$ inside $W$. Thus $K$ is
[hereditarily Lindelöf](countable-network-implies-hereditarily-lindelof.md).
Being compact, it is
[sequentially compact](compact-hereditarily-lindelof-implies-sequentially-compact.md).

Write the members of $\mathcal N$ contained in $U$ as an increasing
union of finite families $\mathcal F_n$. If none covers $K$, choose
$x_n\in K\setminus\bigcup\mathcal F_n$. A subsequence converges to
some $x\in K$. Choose one of the finitely many $S$ with
$x\in\operatorname{int} S$. A tail of the subsequence and its limit
form a compact subset of $U\cap S$. Finitely many members of
$\mathcal N_S$ cover this compact set inside $U\cap S$.
All these members belong to $\mathcal F_n$ for sufficiently large $n$,
contradicting the choice of $x_n$ along the subsequence.
Thus some $\mathcal F_n$ covers $K$ inside $U$. $\blacksquare$
