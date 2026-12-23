---
value: true
status: lean
lean: TopologyByExample.MadCofinite.semiregularSpace
---
The set $\{n\}$ is open and closed for $n\in\mathbb N$. Let $U$ be an open set containing $p_A$. Then
$p_A\in U^\circ\subseteq U$, and we show that $\operatorname{int}\overline{U^\circ}=U^\circ$.

A natural number in $\overline{U^\circ}$ belongs to $U^\circ$, since it is isolated. Suppose that
$p_B\in\operatorname{int}\overline{U^\circ}$. Then all but finitely many elements of $B$ lie in $\overline{U^\circ}$
and hence in $U^\circ$. As $B$ is infinite, $U^\circ$ meets $B$, so $p_B\in U$ and therefore $p_B\in U^\circ$.
$\blacksquare$
