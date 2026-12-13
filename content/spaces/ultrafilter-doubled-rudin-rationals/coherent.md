---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterDoubledRudinRationals.not_coherentSpace
---
Since $X$ is $T_1$, every subset is saturated. Fix $x_0$ in Rudin's Dowker space and put $u_n = (x_0, \frac{1}{n+1})$. Both $K_1 = \{\operatorname{base}(x_0, 0)\} \cup \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ and $K_2 = \{\operatorname{dup}(x_0, 0)\} \cup \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ are compact, whereas their intersection $K_1 \cap K_2 = \{\operatorname{base}(u_n) : n \in \mathbb{N}\}$ is an infinite discrete subspace and therefore not compact. Thus $X$ is not coherent. $\blacksquare$
