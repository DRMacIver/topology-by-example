---
name: 'First countability from sequences covering compact sets'
kind: general
concerns: {properties: [sigma-locally-finite-k-network, first-countable]}
status: lean
lean: TopologyByExample.SigmaLocallyFiniteKNetwork.firstCountable_of_compact_covers
---
## Statement

Suppose $X$ has a
[σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md).
Assume that for each open $U$ and each sequence of subsets $D_n$ of $X$
such that every compact $K\subseteq U$ lies in all sufficiently late
$D_n$, the interiors of the $D_n$ cover $U$. Then $X$ is
[first countable](../properties/first-countable.md).

## Proof

Write the $k$-network as $\bigcup_i\mathcal N_i$ with each layer
locally finite. Fix $x\in X$. For each $i$ choose a neighbourhood
$W_i$ of $x$ meeting only finitely many members of $\mathcal N_i$.
The members of the respective layers meeting $W_i$ form a countable
family $\mathcal L$ as $i$ varies.

Given an open neighbourhood $U$ of $x$, put
$$
D_n=\bigcup\{N\in\bigcup_{i\le n}\mathcal N_i:N\subseteq U\}.
$$
Each compact subset of $U$ has a finite cover by network members
inside $U$, so it lies in all sufficiently late $D_n$. Choose $n$
with $x\in\operatorname{int}D_n$. The neighbourhood
$D_n\cap\bigcap_{i\le n}W_i$ lies in the union of finitely many
members of $\mathcal L$ contained in $U$. Thus the finite unions
of members of $\mathcal L$ that are neighbourhoods of $x$ form
a countable neighbourhood base there. $\blacksquare$
