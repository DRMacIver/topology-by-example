---
name: A closed discrete subset criterion for a small diagonal
kind: general
concerns:
  properties: [small-diagonal, t1, countable-extent]
status: lean
lean: TopologyByExample.SmallDiagonal.of_closedDiscrete
---
## Statement

Suppose $X$ is [$T_1$](../properties/t1.md) and every uncountable
subset of $X$ contains an uncountable subset closed and discrete
in $X$. Then $X$ has [a small diagonal](../properties/small-diagonal.md).

## Proof

Let $S$ be an uncountable set of off-diagonal pairs. One coordinate
projection $p$ has uncountable image on $S$, since a product of two
countable sets is countable. Choose an uncountable closed discrete
subset $D$ of $X$ contained in $p[S]$. For each $d\in D$, choose one
pair $z_d\in S$ projecting to $d$.

The set of chosen pairs is closed. Points projecting outside $D$
lie in the open set $p^{-1}(X\setminus D)$. For $d\in D$ choose
an open set $U$ with $U\cap D=\{d\}$. Then
$p^{-1}(U)\setminus\{z_d\}$ is open by the $T_1$ property and
contains every other point projecting to $d$. These open sets cover the
complement of the chosen pairs and miss every one of them. Thus
the closure of the chosen pairs misses the diagonal. $\blacksquare$
