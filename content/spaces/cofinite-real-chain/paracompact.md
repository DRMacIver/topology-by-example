---
value: true
status: lean
lean: TopologyByExample.CofiniteRealChain.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. For each $n \in \mathbb{Z}$, pick $U_n \in \mathcal{U}$ containing $g_n$ and set $V_n = U_n \cap S_n$, where $S_n = \{g_n\} \cup I_{n-1} \cup I_n$. Then $I_n \setminus U_n$ is finite. For each $x \in I_n \setminus U_n$, pick $W_x \in \mathcal{U}$ containing $x$ and set $O_x = W_x \cap I_n$. The family $\mathcal{V} = \{V_n : n \in \mathbb{Z}\} \cup \{O_x : n \in \mathbb{Z},\, x \in I_n \setminus U_n\}$ is an open refinement covering $X$. Each open star $S_n$ meets only $V_{n-1}, V_n, V_{n+1}$ and the finitely many sets $O_x$ with $x \in (I_{n-1} \setminus U_{n-1}) \cup (I_n \setminus U_n)$, so $\mathcal{V}$ is locally finite. Hence $X$ is paracompact. $\blacksquare$
