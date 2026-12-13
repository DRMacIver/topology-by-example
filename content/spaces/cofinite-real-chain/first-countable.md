---
value: false
status: lean
lean: TopologyByExample.MainClosures.cofiniteRealChain_not_firstCountableTopology
---
## Proof

Suppose $(U_k)_{k \in \mathbb{N}}$ is a countable neighbourhood base at $g_0$. For each $k$, the set $I_0 \setminus U_k$ is finite, so $\bigcup_{k \in \mathbb{N}} (I_0 \setminus U_k)$ is countable. Since $I_0$ is uncountable, there is a point $a \in I_0$ belonging to every $U_k$, contradicting that $S_0 \setminus \{a\}$ is an open neighbourhood of $g_0$ containing no $U_k$. $\blacksquare$
