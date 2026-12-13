---
value: true
status: lean
lean: TopologyByExample.NewHelperBaseMainClosures.wilanskyUltrafilter_countablyMetacompact
---
Let $\{U_n : n \in \mathbb{N}\}$ be a countable open cover. For each limit point $b$, let $m(b)$ be the least index with $b \in U_{m(b)}$. Set $W_n = (U_n \cap \{k \in \mathbb{N} : k \ge n\}) \cup \{b : m(b) = n\}$; each $W_n$ is open because every limit point's trace filter is contained in the cofinite filter, and $W_n \subseteq U_n$. Adjoining the isolated singletons $\{k\}$ for $k \in \mathbb{N}$ yields an open refinement in which each limit point belongs only to $W_{m(b)}$ and each $k \in \mathbb{N}$ belongs only to $\{k\}$ and to $W_n$ with $n \le k$. $\blacksquare$
