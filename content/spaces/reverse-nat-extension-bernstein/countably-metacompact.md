---
value: false
status: lean
lean: TopologyByExample.ReverseNatExtensionBernstein.not_countablyMetacompactSpace
---
## Proof

Consider the countable open cover $\{U_n : n \in \mathbb{N}\}$ of $Y$, where $U_n = \iota_1(X) \cup \iota_2(\{0, \dots, n\})$. Suppose for a contradiction that $\mathcal{V}$ is a point-finite open refinement of this cover.

For each $k \in \mathbb{N}$, choose $V_k \in \mathcal{V}$ with $\iota_2(k) \in V_k$. Because $\mathcal{V}$ refines $\{U_n : n \in \mathbb{N}\}$, each $V \in \mathcal{V}$ is contained in $U_n$ for some $n \in \mathbb{N}$, so $\iota_2(n + 1) \notin V$. Consequently, for every $k \in \mathbb{N}$ there exists $m \in \mathbb{N}$ with $\iota_2(m) \notin V_k$, which implies $V_m \ne V_k$. Thus the set $\{V_k : k \in \mathbb{N}\}$ is infinite.

On the other hand, each $V_k$ is an open set meeting $\iota_2(\mathbb{N})$ at $\iota_2(k)$, and every open subset of $Y$ is downward closed on $\iota_2(\mathbb{N})$, so $\iota_2(0) \in V_k$ for every $k \in \mathbb{N}$. Hence infinitely many members of $\mathcal{V}$ contain $\iota_2(0)$, contradicting that $\mathcal{V}$ is point-finite. $\blacksquare$
