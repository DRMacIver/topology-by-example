---
value: false
status: lean
lean: TopologyByExample.BingExampleG.michael_not_fullyT4Space
---
## Proof

Let $\mathcal{U}$ be the collection of all open subsets of $Y$ that meet $M$ in at most one point. Then $\mathcal{U}$ covers $Y$: each principal point $x_r$ lies in $C^+(\{r\}) \cap Y$, which meets $M$ only at $x_r$, and each $y \in X_{\mathrm{fin}}$ lies in the open singleton $\{y\}$, which is disjoint from $M$.

Suppose $\mathcal{V}$ were an open point-star refinement of $\mathcal{U}$. For each $r \in \mathbb{R}$, choose $V_r \in \mathcal{V}$ containing $x_r$, and choose a finite subset $F_r \subseteq P$ such that $C(x_r, F_r) \cap Y \subseteq V_r$.

By the result that [infinitely many assigned cylinders have a common point](../bing-example-g/results/compatible-cylinders.md), there is a point $y \in X$ belonging to $C(x_r, F_r)$ for infinitely many $r \in \mathbb{R}$. Choose two distinct real numbers $r, s$ among them, and define $z \in X_{\mathrm{fin}}$ to agree with $y$ on $F_r \cup F_s$ and take value $0$ outside $F_r \cup F_s$. Then $z \in C(x_r, F_r) \cap C(x_s, F_s) \cap Y \subseteq V_r \cap V_s$. By the point-star refinement condition at $z$, the union $V_r \cup V_s$ lies in some $U \in \mathcal{U}$. Then $U$ contains both $x_r$ and $x_s$, contradicting the definition of $\mathcal{U}$. $\blacksquare$
