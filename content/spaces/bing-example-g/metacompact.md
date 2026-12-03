---
value: false
status: lean
lean: TopologyByExample.BingExampleG.not_metacompactSpace
---
Let $\mathcal{U}$ be the collection of all open subsets of $X$ that meet $M$ in at most one point. This collection covers $X$: for each $r \in \mathbb{R}$, the open cylinder $C^+(\{r\})$ satisfies $C^+(\{r\}) \cap M = \{x_r\}$, and for each $y \in X \setminus M$, the singleton $\{y\}$ is open and misses $M$.

Suppose for contradiction that $\mathcal{V}$ is a point-finite open refinement of $\mathcal{U}$. For each $r \in \mathbb{R}$, choose $V_r \in \mathcal{V}$ with $x_r \in V_r$. Because each member of $\mathcal{V}$ lies in some member of $\mathcal{U}$ and therefore meets $M$ in at most one point, the sets $V_r$ ($r \in \mathbb{R}$) are pairwise distinct. Inside each $V_r$, choose a finite-coordinate cylinder $C(x_r, F_r) \subseteq V_r$. By the [compatible cylinders result](results/compatible-cylinders.md), some point $y \in X$ belongs to $C(x_r, F_r)$ — and hence to $V_r$ — for infinitely many $r \in \mathbb{R}$. Because the sets $V_r$ are pairwise distinct, $y$ belongs to infinitely many members of $\mathcal{V}$, contradicting point-finiteness. $\blacksquare$
