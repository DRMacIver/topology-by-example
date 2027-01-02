---
name: 'The dominating number bounds $\operatorname{non}^*$ on every positive restriction of a cofinite row ideal'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5]
status: lean
lean: TopologyByExample.Alpha.RowGraphs.dominating_tests_on_rows
---
## Statement

Let $B$ be the [cofinite ideal of a converging array](alpha-triple-tails.md),
with overlaps allowed. Call $I\subseteq\mathbb N$ *positive* if
$I\notin B$. For positive $I$ write
$\operatorname{non}^*(B\restriction I)$ for the least size of
a family $\mathcal Z$ of infinite subsets of $I$ such that
$$
 \forall E\in B\ \exists Z\in\mathcal Z,\quad Z\cap E\text{ is finite}.
$$
This uses only the restriction $B\restriction I=\{E\in B\mid E\subseteq I\}$,
since $Z\subseteq I$ and $E\cap I\in B$ for every $E\in B$.

On every positive $I$,
$$
 \operatorname{non}^*(B\restriction I)\le\mathfrak d,
$$
where $\mathfrak d$ is the [dominating number](bounding-dominating-splitting-numbers.md).

## Proof

Write $B=\mathcal B(F)$ by the
[restriction criterion](alpha-row-restrictions.md). Take a
dominating family $D$ of size $\mathfrak d$. Each $d\in D$
fails to bound $F$ eventually on $I$, so choose $f_d\in F$ with
$$
 Z_d=\{n\in I\mid d(n)<f_d(n)\}
$$
infinite. Given $E\in B$, take an eventual bound $g$ for $F$
on $E$ and choose $d\in D$ with $g\le^*d$. Except at finitely
many $n\in E$ we have $f_d(n)\le g(n)\le d(n)$. Thus $Z_d$
meets $E$ finitely. $\blacksquare$

The first two clauses of the [Cohen trace hypothesis](../axioms/cohen-row-traces.md)
give the [bound $\aleph_1$](alpha-row-traces.md) by a closed cover
argument.
