---
name: Compatible indices on countable closed covers
kind: general
concerns:
  properties: [normal, perfectly-normal]
status: lean
lean: TopologyByExample.HasCompatibleIndices.of_closed_gdelta_cover
---
## Statement

Let a [normal](../properties/normal.md) space $X$ be covered by
countably many closed $G_\delta$ sets $S_n$. If every $S_n$
[admits compatible indices](weak-dimension-compatible-indices.md),
then so does $X$.

## Proof

Given increasing open covers $(E_{ij})_j$ of $X$, choose compatible
functions on each $S_n$ for their restrictions. Let $K_{ni}$ be the
set on which the $i$th function on $S_n$ equals one. It is closed
in $X$ since $S_n$ is closed. Write $S_n$ as the intersection of a
decreasing sequence of open sets $U_{ni}$. Put
$$
K_i=\bigcup_{n\le i}\left(K_{ni}\setminus\bigcup_{m<n}U_{mi}\right).
$$
This finite union of closed sets is closed. Every point $x$ has a
first $n$ with $x\in S_n$. For sufficiently large $i$, one has
$i\ge n$ and none of the finitely many sets $U_{mi}$ with $m<n$
contains $x$. Thus $x$ still belongs to $K_i$ arbitrarily late.

Only that first $n$ can contribute the point $x$ to any $K_i$.
Consequently $K_i\cap K_j\subseteq E_{ij}$ for $i<j$ by compatibility
on $S_n$. Apply the [closed set test](compatible-indices-closed-sets.md).
$\blacksquare$
