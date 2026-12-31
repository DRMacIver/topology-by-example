---
name: 'A regular diagonal in a factor of a monotonically normal product'
kind: transfer
operator: product
clauses:
  - [~result.monotonically-normal, arg2.countable-sets-closed, arg1.regular-gdelta-diagonal]
exchange: true
lean_proof: >-
  fun h ↦ or_iff_not_imp_left.mpr
    (@TopologyByExample.OstaszewskiFan.regularDiagonal X Y _ _ h)
status: lean
lean: TopologyByExample.OstaszewskiFan.regularDiagonal
---
## Statement

Suppose $X\times Y$ is
[monotonically normal](../properties/monotonically-normal.md)
and $Y$ has a [nonclosed countable subset](../properties/countable-sets-closed.md).
Then $X$ has a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md).
The same holds with the two factors exchanged.

## Proof

Take $E\subseteq Y$ countable and $b\in\overline E\setminus E$.
We can assume $X$ is nonempty. Both factors inherit
[monotone normality](product-monotonically-normal-reflection.md)
and are Hausdorff. Indeed for distinct points apply the operator at
each to the complement of the other singleton. The resulting
neighbourhoods are disjoint.

Write $\mu$ for the operator on the product. At each level $e\in E$
let $W_e(a)$ be the horizontal section at height $e$ of
$$
\mu\bigl((a,e),X\times(Y\setminus\{b\})\bigr).
$$
This is an open neighbourhood of $a$.

For an open set $U$ containing $x$ choose open neighbourhoods $P$ of
$x$ and $T$ of $b$ with
$$
P\times T\subseteq \mu((x,b),U\times Y).
$$
Whenever $e\in E\cap T$ and $W_e(a)$ meets $P$, the two chosen
neighbourhoods in the product meet. Since $(x,b)$ misses
$X\times(Y\setminus\{b\})$, the operator forces $a\in U$.

Set $G_e=\bigcup_a W_e(a)\times W_e(a)$. These are open neighbourhoods
of the diagonal. For $x\ne z$ choose disjoint open neighbourhoods
$U,V$, and use the preceding observation at both points, obtaining
$P,T$ and $Q,R$. Choose $e\in E\cap T\cap R$. No $W_e(a)$ meets both
$P$ and $Q$, as this would give $a\in U\cap V$. Thus $P\times Q$
misses $G_e$, so $(x,z)\notin\overline{G_e}$. The intersection of the
closures is exactly the diagonal. Exchanging coordinates proves the
other assertion. $\blacksquare$
