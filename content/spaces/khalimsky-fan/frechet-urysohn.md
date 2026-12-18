---
value: true
status: lean
lean: TopologyByExample.KhalimskyFan.frechet
---
Let $x\in\overline S$. If $x$ lies on a ray, its least neighbourhood meets $S$ in some point $y$. The constant sequence at $y$ converges to $x$.

Suppose $x=\infty$. If $\infty\in S$, take the constant sequence there. Otherwise $S$ must have unbounded indices on at least one ray $R_i$. Indeed, if its indices on each ray $R_j$ were bounded by $N_j$, the neighbourhood $B(f)$ with $f(j)=N_j+1$ would miss $S$. Choose $(i,m_k)\in S$ with $m_k\ge k$ for each $k$. This sequence converges to $\infty$ since every neighbourhood of $\infty$ contains a tail of $R_i$. $\blacksquare$
