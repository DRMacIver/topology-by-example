---
name: The Souslin tree with marker tails fails the Δ property
kind: general
concerns: {properties: [delta-set-space, second-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.not_delta
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the [realization
theorem](souslin-colours-realization.md), and call $q(x)=c(h(x))$ the
*colour* of $x$.

If $Y$ is [second countable](../properties/second-countable.md), then
$X$ is not a [$\Delta$-space](../properties/delta-set-space.md).

## Proof

Fix a colour $t\in Y$. The set $c^{-1}(t)$ is unbounded in $\omega_1$,
so it contains pairwise disjoint unbounded sets $S_k$ for
$k\in\mathbb N$. Put
$$
H_n=\{x:h(x)\in\bigcup_{k\ge n}S_k\}.
$$
The $H_n$ decrease and have empty intersection, since each height
lies in at most one $S_k$.

Suppose $H_n\subseteq V_n$ with each $V_n$ open. The space satisfies
the hypotheses of the [covering
theorem](souslin-colours-hereditarily-lindelof.md), as shown in the
[realization theorem](souslin-colours-realization.md). By the first
part of the [factorization argument](souslin-colours-factor.md), for
each $n$ there is a countable ordinal such that on the cone at any
node of at least that height, membership in $V_n$ depends only on
the colour. Take a node $s$ whose height is at least all these
ordinals. For each $n$ some node above $s$ has its height in $S_n$.
It has colour $t$ and belongs to $H_n\subseteq V_n$, so every node of
colour $t$ above $s$ belongs to $V_n$. Such a node exists, and it
lies in $\bigcap_nV_n$. $\blacksquare$
