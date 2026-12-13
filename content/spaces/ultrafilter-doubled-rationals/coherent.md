---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRationals.not_coherentSpace
---
Since $X$ is $T_1$, every subset is saturated. Let $u_n = \frac{1}{n+1} \in \mathbb{Q}$ for $n \in \mathbb{N}$. Both $K_1 = \{\operatorname{base}(0)\} \cup \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ and $K_2 = \{\operatorname{dup}(0)\} \cup \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ are compact in $X$, because every open neighbourhood of $\operatorname{base}(0)$ or $\operatorname{dup}(0)$ contains $\operatorname{base}(u_n)$ for all sufficiently large $n$. Their intersection $K_1 \cap K_2 = \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ is an infinite discrete subspace of the open copy of $\mathbb{Q}$, hence not compact. Thus $X$ is not coherent. $\blacksquare$
