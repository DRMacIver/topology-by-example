---
value: true
status: lean
lean: TopologyByExample.MediumCluster10.columnLimitGrid_pseudocompactSpace
---
## Proof

Let $f : X \to \mathbb{R}$ be continuous, and set $c = f(\text{corner})$. By continuity at the corner, there is an open neighbourhood $U$ of the corner on which $|f(x) - c| < 1$. Since $U$ contains all but finitely many grid points, every column limit $c_n$ lies in $\overline{U}$, so $|f(c_n) - c| \le 1$ by continuity. Only finitely many grid points lie outside $U$, so $f(X)$ is bounded. Hence the space is pseudocompact. $\blacksquare$
