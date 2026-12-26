---
name: 'Separability of the repetition space'
status: lean
lean: TopologyByExample.OrbitRepetition.separable_iff
order: 8
---
## Statement

The space $R(X)$ is separable if and only if $X$ is separable.

## Proof

*From the factor.* Choose a countable dense subset $D$ of $X^{\mathbb N}$
by using finitely many entries from a countable dense subset of $X$
and filling the tail by a fixed point. Take the countable set
$\bigcup_n T_n(D)$ for the [truncations](density.md). Each $T_n$ is
continuous by its coordinates. Thus the closure of this set in $R(X)$
contains every $T_n(y)$ for $y\in R(X)$, hence also their limit $y$.

*To the factor.* The continuous projection $p_0$ is onto by
[single-coordinate replacement](projections.md), so the image of a
countable dense set is countable and dense. $\blacksquare$
