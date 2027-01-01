---
name: 'Convergent unions from partial transversals below $\mathfrak b$ and $\mathfrak s$'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Transversal.TestsConvergenceOn.uniform_of_bounds
---
## Statement

Fix $x\in X$ and $D\subseteq X$. A set *converges* to $x$ if
each neighbourhood of $x$ contains all but finitely many of its points.

A family $\mathcal L$ of subsets of $X$ *tests a neighbourhood* $U$
of $x$ on $D$ if for every infinite $C\subseteq D$ converging to $x$,
some $W\in\mathcal L$ lies in $U$ and meets $C$ in an infinite set.
The family *tests convergence* at $x$ on $D$ if a set $B\subseteq D$
converges to $x$ whenever $B\setminus U$ is finite for every
neighbourhood $U$ that $\mathcal L$ tests.

Suppose $\mathcal L$ tests convergence at $x$ on $D$ and
$|\mathcal L|<\min\{\mathfrak b,\mathfrak s\}$, where $\mathfrak b$
and $\mathfrak s$ are the [bounding and splitting numbers](bounding-dominating-splitting-numbers.md).
Let $(S_n)_{n\in\mathbb N}$ be pairwise disjoint countably infinite
subsets of $D$ converging to $x$.

There is a [thinning](../properties/partial-transversal-dichotomy.md)
$(T_n)$ such that for every $I\subseteq\mathbb N$, if some set
converging to $x$ meets $T_n$ for every $n\in I$, then
$\bigcup_{n\in I}T_n$ converges to $x$.

## Proof

Use the [thinning lemma](transversal-splitting-thinning.md) to obtain
infinite $T_n\subseteq S_n$ such that, for each $W\in\mathcal L$,
all but finitely many $T_n$ either lie in $W$ or miss it.

Suppose $A$ converges to $x$ and meets $T_n$ for every $n\in I$.
Fix a neighbourhood $U$ tested by $\mathcal L$ and put
$$
 J=\{n\in I\mid T_n\not\subseteq U\}.
$$
If $J$ is infinite, choose $a_n\in T_n\cap A$ for each $n\in J$.
The points $a_n$ are distinct by disjointness. They form an infinite
subset of $D$ converging to $x$, since they lie in $A$. Some
$W\in\mathcal L$ contained in $U$ therefore contains infinitely many
of them. Choose $n\in J$ with $a_n\in W$ beyond the finitely many
exceptions for $W$. Then $T_n\subseteq W\subseteq U$, contradicting
$n\in J$.

Thus $J$ is finite. Each $T_n$ converges to $x$, so the union over
$I$ has only finitely many points outside $U$. The union lies in $D$,
and this holds for every tested neighbourhood, proving convergence.
$\blacksquare$

## Three equal row ideals

On this thinning the [three row ideals](alpha-triple-tests.md)
coincide. Indeed, if a set converging to $x$ meets each $T_n$ for
$n\in I$, the convergent union contains each of those rows in full.
Conversely, a set containing all but finitely many points of each such
row meets each $T_n$ with $n\in I$ in an infinite set, hence in a
nonempty set. $\blacksquare$
