---
name: Small diagonals after adjoining a closed $G_\delta$ point
kind: general
concerns: {properties: [small-diagonal, gdelta-points]}
status: lean
lean: TopologyByExample.SmallDiagonal.of_open_extension
---
## Statement

Suppose $f:X\to Y$ is an open embedding whose image omits just one
point $p$, and $\{p\}$ is $G_\delta$ in $Y$. If $X$ has a
[small diagonal](../properties/small-diagonal.md), so does $Y$.

## Proof

Write $Y\setminus\{p\}$ as the union of closed sets $F_n$ with
$F_n\subseteq F_{n+1}$. The deleted square of $Y$ is covered by the
deleted squares of the $F_n$ and the rectangles
$F_n\times\{p\}$ and $\{p\}\times F_n$.

An uncountable set of pairs off the diagonal meets one of these
pieces in an uncountable set. In the rectangle cases the intersection has
closure in $Y^2$ contained in the rectangle, since both factors are
closed in $Y$. In the first case $F_n$ has a small diagonal as a
[subspace](small-diagonal-injections.md) of $f[X]$. Take an
uncountable subfamily whose closure in $F_n^2$ misses the diagonal.
This is also its closure in $Y^2$. $\blacksquare$
