---
name: A product of two semimetrizable spaces is semimetrizable
kind: transfer
operator: product
rule: all-implies
property: semimetrizable
status: lean
lean: TopologyByExample.SatX1.semi_prod
---
## Statement

If $X$ and $Y$ are [semimetrizable](../properties/semimetrizable.md), so is $X \times Y$.

## Proof

Let $d_X$ and $d_Y$ be symmetric distances (non-negative, symmetric, vanishing exactly on the diagonal) such that the balls $\{x' : d_X(x, x') < r\}$ form a neighbourhood basis at each point $x$ of $X$, and likewise $d_Y$ for $Y$. Put
$$d\big((x, y), (x', y')\big) = \max\{d_X(x, x'),\, d_Y(y, y')\}.$$
It is non-negative and symmetric, and it vanishes exactly when $x = x'$ and $y = y'$. The ball of radius $r$ about $(x, y)$ is the product of the balls of radius $r$ about $x$ and about $y$. Since the balls about $x$ decrease with $r$, and likewise those about $y$, the products of balls of equal radius form a neighbourhood basis of the product topology at $(x, y)$. So $d$ is a symmetric distance whose balls form a neighbourhood basis at every point. $\blacksquare$
