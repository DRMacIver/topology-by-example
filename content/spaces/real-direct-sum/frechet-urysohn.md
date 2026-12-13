---
value: false
status: lean
lean: TopologyByExample.TailCleanupMainClosures.realDirectSum_not_frechetUrysohnSpace
---
Let $A$ be the set of vectors $e_0/(m+1) + e_{m+1}/(n+1)$ for $m, n \in \mathbb{N}$. Every open box around $0$ contains points of $A$, so $0 \in \overline{A}$. If a sequence $(u_k)$ in $A$ converged to $0$, its first coordinate would tend to $0$, forcing its indices $m_k$ to be unbounded; choosing a subsequence with strictly increasing indices $m_{k_i}$ and setting the box radius at coordinate $m_{k_i} + 1$ to $1/(2(n_{k_i} + 1))$ yields an open neighbourhood of $0$ missing every $u_{k_i}$, a contradiction. $\blacksquare$
