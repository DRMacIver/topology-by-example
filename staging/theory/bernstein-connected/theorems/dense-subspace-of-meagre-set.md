---
name: Dense subspaces contained in meagre sets
kind: general
status: lean
lean: TopologyByExample.BernsteinMeagreReservoir.meagre_univ_of_dense_subset
---
## Statement

Let $S$ be a dense subspace of a topological space $X$. If $S$ is contained
in a meagre subset of $X$, then $S$ is meagre in itself.

## Proof

Cover the containing meagre set by countably many closed nowhere dense
subsets $F_n$ of $X$. Each $S\cap F_n$ is closed in $S$. Suppose it had
nonempty relative interior. There would then be an open subset $U$ of $X$
with $\varnothing\ne S\cap U\subseteq F_n$. Since $F_n$ is nowhere dense,
$U\setminus F_n$ is nonempty and open. Density of $S$ gives a point of $S$
in this difference, a contradiction. Thus the $S\cap F_n$ are nowhere
dense in $S$ and cover it. $\blacksquare$
