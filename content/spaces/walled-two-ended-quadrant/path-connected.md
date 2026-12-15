---
value: false
status: lean
lean: TopologyByExample.WalledQuadrant.not_pathPreconnectedSpace
---
Suppose there is a path $\gamma : I \to W$ from $r$ to $(0, 0)$. The set
$S = \{t \in I : \gamma(t) = r\}$ is nonempty ($0 \in S$) and closed (since $\{r\}$ is closed), so
it has a maximum $t_0 \in S$. Because $\gamma(1) = (0, 0) \ne r$, we have $t_0 < 1$.

By continuity at $t_0$, choose $t_1 \in (t_0, 1]$ such that $\gamma([t_0, t_1]) \subseteq V_0$. By
maximality of $t_0$, $\gamma(t) \ne r$ for all $t \in (t_0, t_1]$, so $\gamma(t_1)$ lies in some
horizontal strip $T_n$. Now $V_0 \setminus T_n = V_{n+1} \cup \bigcup_{k < n} T_k$ is open in $W$
and disjoint from the open strip $T_n$. Since $(t_0, t_1]$ is connected, its image
$\gamma((t_0, t_1]) \subseteq V_0$ must lie entirely in $T_n$. However, $\gamma^{-1}(V_{n+1})$ is
a neighbourhood of $t_0$, so it contains some $t_2 \in (t_0, t_1]$, giving
$\gamma(t_2) \in T_n \cap V_{n+1} = \emptyset$, a contradiction. Thus $W$ is not
[path connected](../../properties/path-connected.md). $\blacksquare$
