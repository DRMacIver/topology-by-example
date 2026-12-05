---
value: true
status: lean
lean: TopologyByExample.CircleDoubledSequence.compactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. Because the inclusion $S^1 \hookrightarrow X$ is continuous and $S^1$ is compact, finitely many members $U_1, \dots, U_k \in \mathcal{U}$ cover $S^1$. Pick $U_j$ containing $1 \in S^1$; by definition of open neighbourhoods of $1$ (which is not among the $q_n$), there is $\varepsilon > 0$ such that every $y \in X$ with $|\pi(y) - 1| < \varepsilon$ belongs to $U_j$. Since $q_n \to 1$, all but finitely many twin points $t_n$ lie in $U_j$. Adding one member of $\mathcal{U}$ for each remaining twin point yields a finite subcover of $X$. Therefore $X$ is compact. $\blacksquare$
