---
name: 'Relative compactness and $\alpha_3$ in completely normal $\sigma$-discrete spaces'
kind: general
concerns:
  properties: [completely-normal, t1, sigma-discrete, alpha-3]
status: lean
lean: TopologyByExample.Alpha.three_of_discrete_absorption
---
## Statement

Let $X$ be a [completely normal](../properties/completely-normal.md)
[$\sigma$-discrete](../properties/sigma-discrete.md)
[$T_1$](../properties/t1.md) space. Suppose for each $x\in X$ there
is a set $V$ such that

* every open cover of $X$ has a finite subfamily covering $V$,
* whenever each neighbourhood of $x$ misses only finitely many points
  of a set $S$, so does $V$.

Then $X$ has [$\alpha_3$](../properties/alpha-3.md).

## Proof

Let $(S_n)_{n\in\mathbb N}$ be countably infinite sets converging to
$x$, and take $V$ as in the statement. Form the filter of all sets
$P$ for which $S_n\setminus P$ is finite for all sufficiently large
$n$. It is proper since each $S_n$ is infinite. It contains $V$,
the countable set $\bigcup_n S_n$ and all neighbourhoods of $x$.

Extend this filter to an [ultrafilter](../glossary/filter-and-ultrafilter.md)
$p$. Each member of $p$ meets arbitrarily late $S_n$ in infinite
sets, since otherwise its complement would belong to the original
filter. By the [countable base result](sigma-discrete-ultrafilter.md)
there is a filter contained in $p$ converging to $x$ with a decreasing
countable base $(B_j)_{j\in\mathbb N}$.

Choose $n_j>j$ so that $B_j\cap S_{n_j}$ is infinite. Put
$$
A=\bigcup_j(B_j\cap S_{n_j}).
$$
This countably infinite set meets infinitely many of the $S_n$ in
infinite sets. Each neighbourhood of $x$ contains all sufficiently
late $B_j$ and misses only finitely many points of each earlier
$S_{n_j}$. Thus $A$ converges to $x$. $\blacksquare$
