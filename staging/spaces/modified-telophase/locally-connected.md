---
value: false
status: lean
lean: TopologyByExample.ModifiedTelophase.not_locallyConnectedSpace
---
Suppose that $X$ is locally connected. Then the connected component $C$ of $\infty_E$ in the open
set $U_E(0)$ is a neighbourhood of $\infty_E$, so it contains some $U_E(a)$. Choose a natural number
$k$ with $a < 2k + 1$; the odd number $2k + 1$ is not in $E$, so $2k + 1 \in C$.

Let $m = 2k + 2 \in E$. The sets $U_E(m)$ and $[0, m)$ are open and disjoint, and they cover
$U_E(0)$, since $U_E(0)$ does not contain $m$. As $C$ is connected, contains $\infty_E \in U_E(m)$
and lies in $U_E(0)$, it lies in $U_E(m)$. But $2k + 1 < m$, so $2k + 1 \notin U_E(m)$, a
contradiction. $\blacksquare$
