---
value: true
status: lean
lean: TopologyByExample.InterlockingInterval.metacompactSpace
---
The generating sets $S_n = (0, \tfrac1n) \cup (n, n + 1)$ for $n \ge 1$ form a point-finite open cover of $X$: any $x \in X$ satisfies $x < \tfrac1n$ for only finitely many $n$, and lies in $(n, n + 1)$ for at most one $n$.

This cover refines every open cover $\mathcal{U}$ of $X$. Indeed, for each $n \ge 1$, choose $U_n \in \mathcal{U}$ containing $n + \tfrac12 \in (n, n + 1)$. Since $S_n$ is the [smallest neighbourhood](results/smallest-neighbourhoods.md) of $n + \tfrac12$, we have $S_n \subseteq U_n$. Thus $\{S_n : n \ge 1\}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
