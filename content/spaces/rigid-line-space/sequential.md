---
value: true
status: lean
lean: TopologyByExample.RigidLineSpace.sequentialSpace
---
*A criterion for convergence.* Let $(u_n)$ be a sequence of distinct points with set of values $T$, and let $a\in X$.
Suppose that $T$ is contained in a line that contains $a$, or that $T$ meets every line in a finite set. Then $(u_n)$
converges to $a$. For let $U$ be an open set containing $a$, and suppose that $T\setminus U$ is infinite. The set
$X\setminus U$ is thin. In the first case it contains the line, and hence $a$, a contradiction. In the second case
some line meets $T\setminus U$ in an infinite set, a contradiction.

*Sequentially closed sets are closed.* Let $S\ne X$ contain the limits of all convergent sequences of its points. We
show that $S$ is thin.

If a line $L$ meets $S$ in an infinite set, then a sequence of distinct points of $L\cap S$ converges to every point
of $L$. So $L\subseteq S$.

Suppose that an infinite set $T\subseteq S$ meets every line in a finite set. Then a sequence of distinct points of $T$
converges to every point of $X$. So $S=X$, a contradiction. $\blacksquare$
