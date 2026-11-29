---
name: Sequentially compact
aliases: []
cross_ids:
  steen-seebach: sequentially-compact
  pi-base: P000020
  mathlib: SeqCompactSpace
lean: SeqCompactSpace X
---
## Definition

A space $X$ is **sequentially compact** if every sequence in $X$ has a
convergent subsequence: for every sequence $(x_n)$ there are indices
$n_0 < n_1 < n_2 < \cdots$ and a point $y \in X$ such that $x_{n_k} \to y$ as
$k \to \infty$. In particular the empty space is sequentially compact.
