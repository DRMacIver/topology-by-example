---
value: false
status: lean
lean: TopologyByExample.ScottPowerSetOmegaOne.not_radialSpace
---
The finite sets accumulate at the point $\omega_1$ itself. Suppose a well-ordered family $(s_t)$ of finite sets converges to it. For each $\xi$ there is an index $\beta(\xi)$ with $\xi \in s_t$ for all $t \ge \beta(\xi)$. The sets $G_t = \{\xi : \beta(\xi) \le t\}$ are contained in $s_t$, so are finite, they increase with $t$, and their union is all of $\omega_1$. For each $n$, the union $H_n$ of those $G_t$ with at most $n$ elements has at most $n$ elements: if it had $n+1$ elements, choose for each a $G_t$ containing it with at most $n$ elements, and take the largest of these finitely many $t$; its $G_t$ would contain all $n+1$ elements. Thus $\omega_1 = \bigcup_n H_n$ is countable, a contradiction. $\blacksquare$
