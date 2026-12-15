---
value: true
status: lean
lean: TopologyByExample.CompactUncountableStar.injectivelyPathConnectedSpace
---
## Proof

For each $(r, u) \in Y$, define $\gamma_{r, u} : [0, 1] \to X$ by $\gamma_{r, u}(t) = (r, (1 - t) u + t)$ for $t < 1$ and $\gamma_{r, u}(1) = \infty$. On $[0, 1)$, $\gamma_{r, u}$ is continuous into $Y$ and hence into $X$. At $t = 1$, every open neighbourhood of $\infty$ omits a compact set $K \subseteq Y$ whose intersection with $\{r\} \times [0, 1)$ is compact and thus bounded above in the second coordinate by some $c < 1$, so $\gamma_{r, u}(t)$ lies outside $K$ for all $t$ close to $1$. Since $u < 1$, the map $t \mapsto (1 - t)u + t$ is strictly increasing on $[0, 1)$, so $\gamma_{r, u}$ is an injective path from $(r, u)$ to $\infty$.

Two distinct points $(r, u)$ and $(r, v)$ on the same spike are joined by the linear injective path $t \mapsto (r, (1 - t) u + t v)$. Two points $(r_1, u)$ and $(r_2, v)$ on distinct spikes are joined by concatenating $\gamma_{r_1, u}$ with the reverse of $\gamma_{r_2, v}$, whose images meet only at $\infty$. A point of $Y$ and $\infty$ are joined directly by $\gamma_{r, u}$ or its reverse. $\blacksquare$
