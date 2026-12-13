---
value: false
status: lean
lean: TopologyByExample.Theorems.T1BiconnectedBingMainClosures.UltrafilterCantorChain.not_coherentSpace
---
Fix $c_0 \in C$. Since $X$ is $T_1$, every subset is saturated. The odd layer $K_1 = \ell_1(C)$ is compact as a continuous image of $C$, and $K_2 = \{\ell_{0, c_0}\} \cup \ell_1(C \setminus \{c_0\})$ is compact because any open neighbourhood of $\ell_{0, c_0}$ covers $\ell_1(W \setminus \{c_0\})$ for an open neighbourhood $W$ of $c_0$ in $C$, leaving the compact image $\ell_1(C \setminus W)$. Their intersection $K_1 \cap K_2 = \ell_1(C \setminus \{c_0\})$ is homeomorphic to $C \setminus \{c_0\}$ via the open embedding $\ell_1$, hence is not compact. Thus $X$ is not coherent. $\blacksquare$
