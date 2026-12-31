---
name: Infinite fibres turn $\alpha_{1.5}$ into $\alpha_1$
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
status: lean
lean: TopologyByExample.Alpha.one_of_half_representatives
---
## Statement

Let $X$ have [$\alpha_{1.5}$](../properties/alpha-1-5.md). Suppose
$f:X\to Y$ is continuous, $x\in X$, and all points of $Y$ except
possibly $f(x)$ are isolated. Suppose $H\subseteq X$ meets every
fibre over $Y\setminus\{f(x)\}$ in an infinite set and each
neighbourhood of $x$ contains $H\cap f^{-1}(U)$ for some
neighbourhood $U$ of $f(x)$.

Then $Y$ has [$\alpha_1$](../properties/alpha-1.md).

## Proof

An infinite set cannot converge to an isolated point. Given countably
infinite sets $S_i$ converging to $f(x)$, delete $f(x)$ from each
and let $T_n$ be the union of the first $n+1$ resulting sets.

Choose one representative in $H$ of each value in each $T_n$,
using distinct points for all the choices. There are countably many
requests, and at each step infinitely many points in the relevant fibre.
The representative sets $R_n$ are pairwise disjoint. They converge
to $x$ because $T_n$ converges to $f(x)$ and the restriction of $f$
to each $R_n$ is injective.

By $\alpha_{1.5}$ some set $A\subseteq\bigcup_n R_n$ converges to
$x$ and contains almost all of $R_n$ for infinitely many $n$.
Then $f[A]$ converges to $f(x)$ by continuity. For each $i$, take
such an $n\ge i$. Its image $T_n$ includes $S_i\setminus\{f(x)\}$,
so $f[A]$ contains almost all of $S_i$. $\blacksquare$
