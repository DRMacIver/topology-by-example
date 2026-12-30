---
name: Four steps in a neighbourhood of the diagonal
kind: general
concerns: {properties: [countable-extent, t1, strongly-collectionwise-normal]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.square
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space in which any two
uncountable closed sets intersect. If $R$ is a neighbourhood of the
diagonal in $X^2$, there is a countable $D\subseteq X$ with
$$
(X\setminus D)^2\subseteq R\circ R\circ R\circ R.
$$

## Proof

We may suppose $X$ uncountable and $R$ symmetric. Choose an open
neighbourhood $U_x$ of each $x$ with $U_x^2\subseteq R$. Take a
maximal set $A$ meeting each $U_x$ in at most one point. It is
closed discrete, since $X$ is $T_1$. Such a set must be countable,
as otherwise it splits into two disjoint uncountable closed sets.

Write $R[a]=\{y:(a,y)\in R\}$. By maximality the sets $R[a]$ for
$a\in A$ cover $X$, so some $R[a]$ is uncountable. If $y$ belongs to its closure, $U_y$ meets
$R[a]$. Hence $U_y\subseteq(R\circ R)[a]$. The closed complement
of the interior of $(R\circ R)[a]$ misses $\overline{R[a]}$, so
it is countable. Outside that complement any two points can be
joined via $a$ in four steps. $\blacksquare$
