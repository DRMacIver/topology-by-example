---
value: true
status: lean
lean: TopologyByExample.LineExtension.sequentialSpace
---
*A criterion for convergence.* Let $(u_n)$ be a sequence of distinct points of $J$ with set of values $T$, and let
$a\in X$. Suppose that $T$ is contained in a line that contains $a$, or that $T$ meets every line in a finite set.
Then $(u_n)$ converges to $a$. For let $U$ be an open set containing $a$, and suppose that $T\setminus U$ is infinite.
The set $X\setminus U$ is thin. In the first case it contains the line, and hence $a$, a contradiction. In the second
case some line meets $T\setminus U$ in an infinite set, a contradiction.

*Sequentially closed sets are closed.* Let $A\ne X$ contain the limits of all convergent sequences of its points. We
show that $A$ is thin.

The space $S$ is [second countable](../coded-cylinder-space/second-countable.md) and hence first countable. Since $S$
is a subspace of $X$, the set $A\cap S$ contains the limits in $S$ of its sequences. So it is closed in $S$.

If a line $L$ meets $A$ in an infinite set, then $L\cap A\cap J$ is infinite, because $L\cap S$ is finite. A sequence
of distinct points of this set converges to every point of $L$. So $L\subseteq A$.

Suppose that an infinite set $T\subseteq A\cap J$ meets every line in a finite set. Then a sequence of distinct points
of $T$ converges to every point of $X$. So $A=X$, a contradiction. $\blacksquare$
