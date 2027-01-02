---
name: Domination on a positive subset by members of a cofinite scale
kind: general
concerns:
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.CofiniteScale.on_positive
references:
  - source: szewczak-tsaban-menger
    locator: "Definition 4.1"
    note: "The scale definition for the cofinite filter."
---
## Statement

Write $u\le^*v$ for eventual domination and $\mathfrak b$ for
the [bounding number](bounding-dominating-splitting-numbers.md).
A *cofinite scale* is a family $X$ of at least $\mathfrak b$
strictly increasing functions $\mathbb N\to\mathbb N$ with the
following property. For every strictly increasing $z$ there is a
strictly increasing $t$ such that
$$
 \{k\mid z(k)<t(k)\}\text{ is infinite},\qquad
 |\{x\in X\mid t\not\le^*x\}|<\mathfrak b.
$$
Requiring $z(k)\le t(k)$ infinitely often gives the same definition.
Indeed, apply that version to $z+1$.

Let $X$ be a cofinite scale and let $I$ be an ideal on
$\mathbb N$ with [meagre restrictions](alpha-interval-restrictions.md).
For every $f:\mathbb N\to\mathbb N$ and $D\notin I$ there are
$W\subseteq D$ outside $I$ and $L\subseteq\mathbb N^{\mathbb N}$
of size less than $\mathfrak b$ such that
$$
 \{n\in W\mid x(n)<f(n)\}\text{ is finite for every }x\in X\setminus L.
$$

## Proof

Choose a positive $C\subseteq D$ with $I_C$ meagre.
The family $I_C$ is hereditary since $I$ is closed under subsets.
The [finite block criterion](nonmeagre-hereditary-blocks.md)
gives pairwise disjoint nonempty finite sets $F_k$ such that
no member of $I_C$ contains infinitely many whole $F_k$.
Pass to a subsequence with $\min F_k\ge k$. This is possible
since only finitely many disjoint blocks can meet $[0,k)$.

Put
$$
 z(k)=k+\max\{f(n)\mid n\in F_i,\ i\le k\}.
$$
The maxima are nondecreasing, so $z$ increases strictly. Choose
$t$ as in the definition and put
$$
 U=\{k\mid z(k)<t(k)\},\qquad
 W=C\cap\bigcup_{k\in U} F_k,\qquad
 L=\{x\in X\mid t\not\le^*x\}.
$$
The union of these blocks is outside $I_C$ since $U$ is
infinite. Thus $W\notin I$.

Fix $x\in X\setminus L$. For every sufficiently large $k\in U$
and every $n\in F_k$,
$$
 f(n)\le z(k)<t(k)\le x(k)\le x(n)
$$
since $n\ge k$. Only finitely many finite blocks remain, proving
the assertion. $\blacksquare$
