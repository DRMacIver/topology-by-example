---
name: '$\alpha_{1.5}$ implies $\alpha_1$ when every class of indistinguishable points is infinite'
kind: general
concerns:
  properties: [alpha-1-5, alpha-1]
  operators: [kolmogorov-quotient]
status: lean
lean: TopologyByExample.KolmogorovQuotient.alpha_of_infinite
---
## Statement

Suppose every fibre of the [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
$q:X\to Q$ is infinite. If $X$ has
[$\alpha_{1.5}$](../properties/alpha-1-5.md), then $X$ has
[$\alpha_1$](../properties/alpha-1.md).

## Proof

It suffices to [prove $\alpha_1$ in $Q$](kolmogorov-quotient-alpha-1.md).
For each $y\in Q$ choose distinct representatives $r_n(y)\in q^{-1}(y)$
indexed by $n\in\mathbb N$. Let $S_i$ be countably infinite sets
converging to $y$ in $Q$. The sets
$$
T_n=r_n\left[\bigcup_{i\le n} S_i\right]
$$
are pairwise disjoint and countably infinite. All converge to $r_0(y)$,
since every open neighbourhood of $r_0(y)$ is the inverse image of one
of $y$, and each finite union in the formula converges to $y$.

Take a countably infinite set $A\subseteq\bigcup_n T_n$ converging
to $r_0(y)$ and almost containing $T_n$ for infinitely many $n$.
Then $q[A]$ converges to $y$. For any $i$, take such an $n\ge i$.
As $S_i\subseteq q[T_n]$, the set $S_i\setminus q[A]$ is finite.
Thus $q[A]$ is infinite and gives the required amalgamation.
$\blacksquare$
