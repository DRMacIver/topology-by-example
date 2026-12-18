---
value: true
status: lean
lean: instance
---
## Proof

For any $(x, h) \in \mathbb{R}^{\mathbb{N}} \times S$ and any coordinate $m \in \mathbb{N}$, the ray $\gamma_{x, h, m} \colon I \to X^*$ defined by $\gamma_{x, h, m}(s) = (x + \frac{s}{1 - s} e_m, h)$ for $s < 1$ and $\gamma_{x, h, m}(1) = \infty$ is a continuous injective path from $(x, h)$ to $\infty$: its $m$-th coordinate is strictly increasing, and any compact subset $C \subseteq \mathbb{R}^{\mathbb{N}} \times S$ has bounded $m$-th coordinate, so $\gamma_{x, h, m}(s) \notin C$ for $s$ sufficiently close to $1$.

This joins any finite point to $\infty$ (and reversing joins $\infty$ to any finite point). Given distinct finite points $(x, h_1)$ and $(y, h_2)$: if $h_1 \ne h_2$, the rays $\gamma_{x, h_1, 0}$ and $\gamma_{y, h_2, 0}$ are disjoint on $[0, 1)$, so concatenating the first with the reverse of the second gives an injective path through $\infty$; if $h_1 = h_2$, choose a coordinate $k_0$ with $x_{k_0} \ne y_{k_0}$ and pick $m \ne k_0$, so the rays $\gamma_{x, h_1, m}$ and $\gamma_{y, h_2, m}$ have constant distinct $k_0$-th coordinates on $[0, 1)$ and are again disjoint there, yielding an injective path through $\infty$. $\blacksquare$
