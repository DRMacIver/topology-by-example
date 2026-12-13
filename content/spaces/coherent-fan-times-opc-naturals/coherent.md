---
value: false
status: lean
lean: TopologyByExample.CoreProductTransfers.coherentFanTimesOpcNaturals_not_coherentSpace
---
Let $T = \{((i, 0), i) : i \in \mathbb{N}\}$, and put $K_1 = T \cup \{((0, 0), \infty)\}$ and $K_2 = T \cup \{((0, 1), \infty)\}$. Because both factors are $T_1$, the product is $T_1$, so every subset is saturated. Every open neighbourhood of $((0, 0), \infty)$ contains all points $((i, 0), i)$ for sufficiently large $i$, leaving only finitely many points of $K_1$ outside it; hence $K_1$ is compact. The same argument shows that $K_2$ is compact. Their intersection is $K_1 \cap K_2 = T$, whose projection to the second factor is the non-compact open discrete subspace $\mathbb{N}$ of $\mathbb{N}^*$, so $T$ is not compact. Therefore the product is not [coherent](../../properties/coherent.md). $\blacksquare$
