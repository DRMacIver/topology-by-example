---
value: false
status: lean
lean: TopologyByExample.RigidLineRows.not_coreCompactSpace
---
Let $U=X\setminus\{\infty_0,\infty_1\}$. This is an open set. Let $W\subseteq U$ be an open set that meets $J$. We
find an open cover of $U$ such that no finite subfamily covers $W$.

The set $W\cap J$ is a nonempty open subset of $J$, so it has a countable complement in $J$ and is infinite. For each
$b\in W\cap J$ choose a point of $W$ in the row of $b$ of index $1$, and let $T$ be the set of the chosen points. Then
$T$ is infinite, and $T\cup\{\infty_1\}$ is closed. The open set $X\setminus(T\cup\{\infty_1\})$ and the sets $\{t\}$
with $t\in T$ cover $U$. A finite subfamily contains only finitely many points of $T\subseteq W$. $\blacksquare$
