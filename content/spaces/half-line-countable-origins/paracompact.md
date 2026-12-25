---
value: false
status: lean
lean: TopologyByExample.HalfLineCountableOrigins.not_paracompactSpace
---
Consider the open cover $\mathcal{U} = \{U_n : n \in \mathbb{N}\}$ where $U_n = (0, \infty) \cup \{n\}$. If $\mathcal{V}$ is any open refinement of $\mathcal{U}$, choose for each $n$ a member $V_{i(n)} \in \mathcal{V}$ containing origin $n$. Since $n$ belongs only to $U_n$, any $U_k \supseteq V_{i(n)}$ must have $k = n$, so the indices $i(n)$ are pairwise distinct. Each $V_{i(n)}$ contains $(0, \delta_n)$ for some $\delta_n > 0$. Any neighbourhood $W$ of origin $0$ contains $(0, \varepsilon)$ for some $\varepsilon > 0$, so $W$ meets every $V_{i(n)}$ (at $\min(\varepsilon, \delta_n)/2$). Thus $\mathcal{V}$ is not locally finite at origin $0$. $\blacksquare$
