---
name: Points of the Stone–Čech remainder of a normal space have no countable neighbourhood base
kind: general
status: lean
lean: TopologyByExample.StoneCechHomeomorphisms.mem_range_of_isCountablyGenerated
concerns:
  properties: [normal, t2, first-countable]
---
## Statement

Let $X$ be a [normal](../properties/normal.md) [Hausdorff](../properties/t2.md) space and let $y\in\beta X\setminus X$ be a point of the remainder of its
[Stone–Čech compactification](../glossary/stone-cech-compactification.md). Then $y$ has no countable neighbourhood base in $\beta X$.

## Proof

Suppose that $y$ has a countable neighbourhood base. Since $X$ is dense in $\beta X$, there is a sequence $(x_n)$ in $X$ that converges
to $y$. The set $S=\{x_n:n\in\mathbb N\}$ is infinite, since otherwise it would be closed in $\beta X$ and contain $y$.

*Every subset $A$ of $S$ is closed in $X$.* Let $z\in X\setminus A$. Since $z\neq y$, there are disjoint open sets in $\beta X$ containing $z$ and $y$. The second one contains
almost all $x_n$. So $z$ has a neighbourhood that contains only finitely many points of $A$, and a smaller one that contains none.

Choose two disjoint infinite sets $P,Q\subseteq S$. They are closed in $X$. As $X$ is normal, there is a continuous function $g\colon X\to[0,1]$ with $g=0$ on $P$ and $g=1$ on $Q$. Let
$\tilde g\colon\beta X\to[0,1]$ be its continuous extension. Then $g(x_n)\to\tilde g(y)$. But $g(x_n)=0$ for infinitely many $n$
and $g(x_n)=1$ for infinitely many $n$. This is a contradiction. $\blacksquare$
