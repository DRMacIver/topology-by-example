---
name: A bound for agreement on the diagonal
order: 2
status: lean
lean: TopologyByExample.OscillatingPairs.diagonal_bound
---
## Statement

If $H\subseteq Y^2$ is a $G_\delta$ containing the diagonal, there
is a $\delta<\omega_1$ such that $(x,y)\in H$ whenever
$x(\alpha)=y(\alpha)$ for all $\alpha\le\delta$.

## Proof

Write $H=\bigcap_n U_n$ with each $U_n$ open.
For each $n$ cover $Y$ by basic cylinders $V$ with $V\times V\subseteq U_n$.
Such a cylinder about $x$ can be taken inside the intersection of
the sides of a rectangle around $(x,x)$ in $U_n$.

For each cover choose a countable subcover by
[hereditary Lindelöfness](../hereditarily-lindelof.md).
Only countably many coordinates occur in all chosen cylinders
together, so they have a countable upper bound $\delta$. If $x$ and
$y$ agree through $\delta$, each chosen cylinder containing $x$
also contains $y$. Thus $(x,y)$ belongs to every $U_n$. $\blacksquare$
