---
value: false
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Sweep30E2Constructions.doubleArrow_prod_not_completelyNormalSpace
---
Write $u(x)$ and $l(x)$ for the upper and lower points over $x$ in the
[double arrow space](../double-arrow/index.md). The antidiagonal
$$A=\{(u(x),u(1-x)):0<x<1\}$$
is discrete. Indeed, the product of the open rays above $l(x)$ and
$l(1-x)$ meets $A$ only in the point indexed by $x$, since any index
$y$ in this intersection satisfies both $y\ge x$ and $1-y\ge 1-x$.

Take a countable dense subset $D$ of the square, which exists by
[separability of the factors](../double-arrow/separable.md). Remove
$\overline A\setminus A$ from the square. This leaves an open subspace
$V$ containing $A$, since discreteness makes $A$ relatively open in
$\overline A$. Then $D\cap V$ is countable and dense in $V$, and $A$
is closed and discrete there.

If the square were completely normal, $V$ would be normal. Then each subset $B$ of $A$ would admit an open
neighbourhood $U_B$ in $V$ whose closure misses $A\setminus B$. The
trace of $U_B$ on $D\cap V$ determines $B$, since its closure in $V$
meets $A$ precisely in $B$. This would inject the power set of $A$ into
the power set of a countable set, contradicting Cantor’s theorem.
$\blacksquare$
