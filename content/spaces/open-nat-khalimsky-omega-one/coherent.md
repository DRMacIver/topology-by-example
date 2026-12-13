---
value: true
status: lean
lean: TopologyByExample.MediumCluster7MainClosures.OpenNatKhalimskyOmegaOne.coherentSpace
---
## Proof

Let $K_1, K_2 \subseteq Y$ be compact saturated subsets, where $Y = B \sqcup \mathbb{N}$ is the open $\mathbb{N}$-extension of the Khalimsky $\omega_1$-line $B$. For each $n \in \mathbb{N}$, the basic open set $U_n = B \cup \{0, \dots, n\}$ is compact, because any open set containing $n$ already contains $U_n$. Moreover, if a compact saturated subset $K \subseteq Y$ meets $\mathbb{N}$, then $K \cap \mathbb{N}$ is bounded above (otherwise the ascending open sets $U_n$ cover $K$ with no finite subcover); letting $N = \max(K \cap \mathbb{N})$, every open set containing $N$ contains $U_N$, so saturation forces $K = U_N$. Thus each $K_i$ is either a compact saturated subset of $B$ or equal to $U_{N_i}$ for some $N_i \in \mathbb{N}$. In the four resulting cases, $K_1 \cap K_2$ is either $U_{\min(N_1, N_2)}$, one of $K_1, K_2$, or the intersection of two compact saturated subsets of $B$, which is compact because the Khalimsky $\omega_1$-line is coherent. $\blacksquare$
