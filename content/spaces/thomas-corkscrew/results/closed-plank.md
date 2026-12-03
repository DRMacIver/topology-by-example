---
name: The closed Thomas plank quadrants
status: lean
lean: TopologyByExample.ThomasCorkscrew.closedEmbedding_chart
order: 10
---
## Statement

For each $n \in \mathbb{Z}$, the map $q_n : P \to X$ is a closed embedding, so the plank quadrant $q_n(P)$ is a closed subspace homeomorphic to the Thomas plank.

## Proof

Because $H$ and $K$ are disjoint and the gluing relation identifies only points belonging to distinct copies $P_m$ and $P_{m+1}$, the map $q_n$ is continuous and injective.

Let $C \subseteq P$ be closed. The saturation $q^{-1}(q_n(C))$ consists of $\{n\} \times C$ in $P_n$ together with the corresponding copies of $C \cap H$ and $C \cap K$ in the two neighbouring planks $P_{n-1}$ and $P_{n+1}$. Since $H$ and $K$ are closed in $P$, the intersection of $q^{-1}(q_n(C))$ with each $P_m$ is closed in $P_m$. Moreover, $q^{-1}(q_n(C))$ misses both $\bigcup_{m \ge n + 2} P_m$ and $\bigcup_{m \le n - 2} P_m$ as well as $a^-$ and $a^+$, so its complement satisfies both end conditions and is open in $Z$. Hence $q_n(C)$ is closed in the quotient topology on $X$. Being a continuous closed injection, $q_n$ is a closed embedding. $\blacksquare$
