---
name: 'Small families testing convergence give the partial transversal dichotomy'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_of_tests
---
## Statement

Let $\mathfrak b$ and $\mathfrak s$ be the
[bounding and splitting numbers](bounding-dominating-splitting-numbers.md).
Suppose that for every $x\in X$ and every countable $D\subseteq X$
containing $x$, some family $\mathcal L$ of subsets of $X$
[tests convergence at $x$ on $D$](transversal-splitting-union.md)
and has size less than $\min\{\mathfrak b,\mathfrak s\}$.
Then $X$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

Let $(S_n)_{n\in\mathbb N}$ be pairwise disjoint countably infinite
sets converging to $x$. Suppose every thinning admits an infinite
partial transversal converging to $x$.

Take $D=\{x\}\cup\bigcup_n S_n$, which is countable. The family
given for this $x$ and $D$ yields a
[single thinning $(T_n)$ for all domains](transversal-splitting-union.md).
Choose a partial transversal of this thinning converging to $x$ with
infinite domain $I$. It meets $T_n$ for every $n\in I$, so
$$
 B=\bigcup_{n\in I}T_n
$$
converges to $x$. For each $n\in I$ the intersection $B\cap S_n$
contains the infinite set $T_n$. This is the required alternative.
$\blacksquare$
