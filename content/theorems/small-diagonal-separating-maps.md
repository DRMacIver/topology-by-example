---
name: Testing small diagonals with a family of maps
kind: general
concerns: {properties: [small-diagonal, t1, countable]}
status: lean
lean: TopologyByExample.SmallDiagonal.of_separating
---
## Statement

Let $f_i:X\to Y_i$ be a countable family of continuous maps separating
the points of $X$. Suppose each $Y_i$ has a [small diagonal](../properties/small-diagonal.md), and that for each $i$
either $Y_i$ is [T₁](../properties/t1.md) or every fibre of $f_i$ is
countable. Then $X$ has a small diagonal.

## Proof

Given an uncountable family of pairs off the diagonal, some
$f_i$ separates the entries of uncountably many pairs. Let $S$ be
these pairs and put $g=f_i\times f_i$. If $g[S]$ is uncountable, take
an uncountable $T\subseteq g[S]$ whose closure misses $\Delta_{Y_i}$.
The set $S\cap g^{-1}[T]$ is uncountable and its closure misses
$\Delta_X$ by continuity.

If $g[S]$ is countable, some fibre contains uncountably many members
of $S$. The fibres of $f_i$ cannot all be countable, so $Y_i$ is T₁.
The fibre of $g$ is therefore closed and disjoint from $\Delta_X$. $\blacksquare$
