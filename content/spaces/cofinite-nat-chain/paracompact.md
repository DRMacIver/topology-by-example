---
value: true
status: lean
lean: TopologyByExample.CofiniteNatChain.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. For each $n \in \mathbb{Z}$, choose $U_n \in \mathcal{U}$ with $g_n \in U_n$, and set $V_n = U_n \cap S_n$, where $S_n = \{g_n\} \cup I_{n-1} \cup I_n$ is the open star around $g_n$. Because $U_n$ is open and contains $g_n$, the set $I_n \setminus U_n$ is finite. For each $x \in I_n \setminus U_n$, choose $W_x \in \mathcal{U}$ with $x \in W_x$, and set $O_x = W_x \cap I_n$, which is open in $X$ since $I_n$ is open.

The family $\mathcal{V} = \{V_n : n \in \mathbb{Z}\} \cup \{O_x : n \in \mathbb{Z},\, x \in I_n \setminus U_n\}$ is an open cover of $X$ refining $\mathcal{U}$. It is locally finite: for any $n \in \mathbb{Z}$, the open star $S_n$ meets $V_m$ only when $|m - n| \le 1$, and meets $O_x$ only when $x$ lies in the finite set $(I_{n-1} \setminus U_{n-1}) \cup (I_n \setminus U_n)$. Since the open stars $S_n$ cover $X$, every point has an open neighbourhood meeting only finitely many members of $\mathcal{V}$. Therefore $X$ is paracompact. $\blacksquare$
