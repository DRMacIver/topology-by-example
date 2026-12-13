---
value: false
status: lean
lean: TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_not_countablyParacompact
---
Fix a free ultrafilter $u \in \mathcal{U}_\infty$. The sets $U_0 = X \setminus \{(u, k) : k \ge 1\}$ and $U_k = \{(u, k)\} \cup \mathbb{N}$ for $k \ge 1$ form a countable open cover. In any open refinement $\mathcal{V}$, each $(u, k)$ with $k \ge 1$ lies in some $V_k \in \mathcal{V}$ with $V_k \subseteq U_k$, so the sets $V_k$ are pairwise distinct and satisfy $V_k \cap \mathbb{N} \in u$. Any neighbourhood $W$ of $(u, 0)$ also satisfies $W \cap \mathbb{N} \in u$ and therefore meets every $V_k$, so $\mathcal{V}$ is not locally finite at $(u, 0)$. $\blacksquare$
