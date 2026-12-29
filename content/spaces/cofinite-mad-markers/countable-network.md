---
value: true
status: lean
lean: TopologyByExample.MadMarkers.countableNetwork
---
Take the singletons $\{p\}$ and $\{d_n\}$ for $n\in\mathbb N$.
For each of the two sets $Y=\{y_A:A\in\mathcal A\}$ and $Y=M$
choose an injection $f_Y:Y\to\mathbb R$. Both sets have cardinality
at most $\mathfrak c$, since $\mathcal A\subseteq\mathcal P(\mathbb N)$
and $M$ consists of a point and countably many copies of $\mathbb R$.
Add all $f_Y^{-1}(I)$ for open intervals $I$ with rational endpoints.

If $x\in Y$ belongs to an open set $U$, then $Y\setminus U$ is
finite. Choose such an interval $I$ about $f_Y(x)$ avoiding
$f_Y(Y\setminus U)$. Then $x\in f_Y^{-1}(I)\subseteq U$.
Together with the singletons this gives a countable network.
$\blacksquare$
