---
name: 'The partial transversal dichotomy in products below $\mathfrak b$ and $\mathfrak s$'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, indiscrete]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.partial_pi_of_countable_csStar
---
## Statement

Let $X=\prod_{i\in I}X_i$ and let $J$ consist of the indices $i$
for which $X_i$ is [not indiscrete](../properties/indiscrete.md).
Write $\mathfrak b$ and $\mathfrak s$ for the
[bounding and splitting numbers](bounding-dominating-splitting-numbers.md).

If $|J|<\min\{\mathfrak b,\mathfrak s\}$ and every countable subspace
of each $X_i$ for $i\in J$ has
[countable $cs^*$-character](transversal-network-tests.md), then
$X$ has the [partial transversal dichotomy](../properties/partial-transversal-dichotomy.md).

## Proof

If $X$ is empty the conclusion is vacuous. Otherwise fix
$x=(x_i)_{i\in I}\in X$ and a countable $D\subseteq X$ containing $x$.
Write $p_i\colon X\to X_i$ for the coordinate projections.

*Testing one coordinate.* Fix $i\in J$.
Give $D$ the topology induced by the restriction
$p_i|_D\colon D\to p_i[D]$. Since $p_i[D]$ is countable, the hypothesis
and the [theorem on induced topologies](transversal-network-inducing.md)
give a countable $cs^*$-network $\mathcal L_i$ at $x$ in this
topology. Regard its members as subsets of $X$.

Let $U$ be a neighbourhood of $x_i$ in $X_i$. If $A\subseteq D$
is infinite and converges to $x$ in the product, it also converges
in the topology on $D$ induced by $p_i$. Indeed, each open
neighbourhood there is the trace on $D$ of an open cylinder
$p_i^{-1}(V)$ about $x$. Taking $V$ open with $x_i\in V\subseteq U$
gives some $W\in\mathcal L_i$ contained in $p_i^{-1}(U)$ and
meeting $A$ infinitely. This works even when $p_i[A]$ is finite.

*Testing convergence in the product.* Put
$\mathcal L=\bigcup_{i\in J}\mathcal L_i$. For $B\subseteq D$,
suppose $B$ has only finitely many points outside each neighbourhood
[tested by $\mathcal L$](transversal-splitting-union.md). This holds
in particular for all the cylinders just considered. For $i\notin J$
the only neighbourhood of $x_i$ is $X_i$ itself. Thus for every
$i\in I$ and every neighbourhood $U$ of $x_i$, the set
$B\setminus p_i^{-1}(U)$ is finite. Each neighbourhood of $x$ contains
a finite intersection of these cylinders, so it misses only finitely
many points of $B$. This proves that $\mathcal L$ tests convergence
at $x$ on $D$.

We have $|\mathcal L|\le |J|\cdot\aleph_0\le\max\{|J|,\aleph_0\}$.
This is below both cardinals since
[both are uncountable](bounding-dominating-splitting-numbers.md).
The [criterion for small families of tests](transversal-splitting-tests.md)
gives the partial dichotomy. $\blacksquare$

## The threshold for nonempty products

Retain the hypothesis on the countable subspaces and suppose $X$
is nonempty. If $|J|<\mathfrak s$ or $\mathfrak b\le\mathfrak s$,
then $X$ has the partial transversal dichotomy if and only if
$|J|<\mathfrak b$.

*From the bound to the product.* In either case $|J|<\mathfrak b$
gives $|J|<\min\{\mathfrak b,\mathfrak s\}$, so the theorem applies.

*From the product to the bound.* If $|J|\ge\mathfrak b$, the
[large product obstruction](transversal-grid-product.md) rules out
the partial dichotomy since $X$ is nonempty. $\blacksquare$
