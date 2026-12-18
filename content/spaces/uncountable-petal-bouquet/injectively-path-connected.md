---
value: true
status: lean
lean: TopologyByExample.UncountablePetalBouquet.injectivelyPathConnectedSpace
---
## Proof

For each $\alpha < \omega_1$ and $r \in (0, 1]$, define $\gamma_{\alpha, r} : I \to X$ by $\gamma_{\alpha, r}(0) = \infty$ and $\gamma_{\alpha, r}(t) = (\alpha, t r)$ for $t \in (0, 1]$.

*Continuity and injectivity of $\gamma_{\alpha, r}$.* On $(0, 1]$, $\gamma_{\alpha, r}$ is continuous into the open petal $\{\alpha\} \times (0, 1]$. For any open neighbourhood $U$ of $\infty$, the compact complement $K = Y \setminus U$ meets only finitely many petals, and its trace on petal $\alpha$ is a compact subset of $(0, 1]$, hence bounded below by some $\delta > 0$ (taking $\delta = 1$ if the trace is empty). Whenever $0 \le t < \delta / r$, we have $\gamma_{\alpha, r}(t) \in U$; thus $\gamma_{\alpha, r}$ is continuous at $0$ as well. Since $r > 0$, $\gamma_{\alpha, r}$ is injective.

*Arcs between distinct points.* Let $x, y \in X$ be distinct.
- If $x = \infty$ and $y = (\alpha, r)$, then $\gamma_{\alpha, r}$ is an injective path from $x$ to $y$; if $x = (\alpha, r)$ and $y = \infty$, its reverse $\bar{\gamma}_{\alpha, r}(t) = \gamma_{\alpha, r}(1 - t)$ is an injective path from $x$ to $y$.
- If $x = (\alpha, r_1)$ and $y = (\alpha, r_2)$ with $r_1 \ne r_2$, then $t \mapsto (\alpha, (1 - t) r_1 + t r_2)$ is an injective path from $x$ to $y$.
- If $x = (\alpha_1, r_1)$ and $y = (\alpha_2, r_2)$ with $\alpha_1 \ne \alpha_2$, the concatenation of $\bar{\gamma}_{\alpha_1, r_1}$ and $\gamma_{\alpha_2, r_2}$ visits $\{\alpha_1\} \times (0, 1]$ on $[0, \tfrac12)$, $\infty$ at $\tfrac12$, and $\{\alpha_2\} \times (0, 1]$ on $(\tfrac12, 1]$, so it is an injective path from $x$ to $y$. $\blacksquare$
