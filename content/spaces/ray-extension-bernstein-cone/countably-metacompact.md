---
value: false
status: lean
lean: TopologyByExample.RayExtensionBernsteinCone.not_countablyMetacompactSpace
---
## Proof

Consider the countable open cover $\{R_{-n} : n \in \mathbb{N}\}$ of $Y$, where $R_{-n} = \iota_1(X) \cup \iota_2((-n, \infty))$. Suppose for a contradiction that $\mathcal{V}$ is a point-finite open refinement of this cover.

For each $k \in \mathbb{N}$, choose $V_k \in \mathcal{V}$ with $\iota_2(-k) \in V_k$. Because $\mathcal{V}$ refines $\{R_{-n} : n \in \mathbb{N}\}$, each $V \in \mathcal{V}$ is contained in $R_{-n}$ for some $n \in \mathbb{N}$, so $V$ contains no point $\iota_2(r)$ with $r \le -n$. Consequently, for every $k \in \mathbb{N}$ there exists $m \in \mathbb{N}$ with $\iota_2(-m) \notin V_k$, which implies $V_m \ne V_k$. Thus the set $\{V_k : k \in \mathbb{N}\}$ is infinite.

On the other hand, each $V_k$ is an open set meeting $\iota_2(\mathbb{R})$ at $\iota_2(-k)$, and every open subset of $Y$ is upward closed on $\iota_2(\mathbb{R})$, so $\iota_2(0) \in V_k$ for every $k \in \mathbb{N}$. Hence infinitely many members of $\mathcal{V}$ contain $\iota_2(0)$, contradicting that $\mathcal{V}$ is point-finite. $\blacksquare$
