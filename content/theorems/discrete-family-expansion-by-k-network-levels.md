---
name: Disjoint open expansions by levels of a $k$-network
kind: general
concerns:
  properties: [weakly-locally-compact, pointwise-countable-type, sigma-locally-finite-k-network, collectionwise-normal, collectionwise-hausdorff]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.disjoint_open_expansion_of_compact_nhds_or_pointwiseCountableType
---
## Statement

Let $X$ have a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).
Suppose that $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
or [of pointwise countable type](../properties/pointwise-countable-type.md).
Let $(F_i)_{i\in I}$ be a
[discrete family](../properties/collectionwise-normal.md) of closed
sets in $X$. Suppose that for each $i$, whenever $T$ is closed and
disjoint from $F_i$, the sets $F_i$ and $T$ have disjoint open
neighbourhoods. Then there are pairwise disjoint open sets $W_i$
with $F_i\subseteq W_i$ for every $i\in I$.

## Proof

Write the $k$-network as $\bigcup_{k\in\mathbb N}\mathcal N_k$
with each $\mathcal N_k$ locally finite.

*Shrinking around each set.* For each $i$, the union of the other
$F_j$ is closed by local finiteness and disjoint from $F_i$ by
discreteness. Separate $F_i$ from that union by disjoint open sets.
The open set $U_i$ on the side of $F_i$ has closure missing all
other $F_j$. Separate $F_i$ again from $X\setminus U_i$, obtaining
an open $G_i$ with
$$
F_i\subseteq G_i\subseteq\overline{G_i}\subseteq U_i.
$$

*Choosing a level at each point.* Fix $x\in F_i$. Write $A_n$ for
the union of the members of $\mathcal N_0,\dots,\mathcal N_n$
contained in $U_i$. Each compact subset of $\overline{G_i}$ lies
in some $A_n$, since finitely many network members inside $U_i$
cover it. We claim that some $A_n$ is a neighbourhood of $x$.

* In the weakly locally compact case, intersect a compact neighbourhood
  of $x$ with $\overline{G_i}$. This gives a compact neighbourhood
  contained in some $A_n$.
* In the case of pointwise countable type, take a compact $K\ni x$
  with a decreasing countable neighbourhood base $(B_n)$ at $K$.
  If no $A_n$ is a neighbourhood of $x$, choose
  $y_n\in(B_n\cap\overline{G_i})\setminus A_n$. Then
  $K\cup\{y_n:n\in\mathbb N\}$ is compact. Indeed, in any open cover,
  finitely many members cover $K$ and their union contains some $B_m$,
  leaving only finitely many $y_n$ to cover. Intersect this compact
  set with $\overline{G_i}$. The result is a compact subset of
  $\overline{G_i}$ containing every $y_n$. It lies in some $A_n$,
  contradicting $y_n\notin A_n$.

Choose $n_x$ with $x\in\operatorname{int} A_{n_x}$ and remove from
this interior every $\overline N$ with
$N\in\mathcal N_k$, $k\le n_x$ and $x\notin\overline N$. This leaves
an open neighbourhood $V_x$ of $x$. Indeed, the closures in each
level are locally finite, since an open set meeting a closure meets
the original set. Thus the removed sets have closed union in each
of the finitely many levels.

*Disjointness.* Put $W_i=\bigcup_{x\in F_i}V_x$. Suppose $z\in V_x\cap V_y$
with $x\in F_i$, $y\in F_j$ and $i\ne j$. Exchange the points and
indices if necessary so that $n_x\le n_y$. By construction,
$z$ belongs to some $N\subseteq U_i$ at a level at most $n_x$.
Since $z\in V_y$, we have $y\in\overline N$. This contradicts
$\overline N\subseteq\overline{U_i}$ and
$\overline{U_i}\cap F_j=\varnothing$. $\blacksquare$
