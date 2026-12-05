---
value: true
status: lean
lean: TopologyByExample.DispersionCantorChain.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. Choose $U_p \in \mathcal{U}$ with $p \in U_p$, and set $W_p = U_p \cap S_*$. Because $U_p$ is open and contains $p$, the set $F_0 = \{c \in C : \ell_{0, c} \notin W_p\}$ is finite. For each $c \in F_0$, choose $U_c \in \mathcal{U}$ with $\ell_{0, c} \in U_c$ and set $W_c = U_c \cap E_0$. Define the finite open family $\mathcal{V}_* = \{W_p\} \cup \{W_c : c \in F_0\}$, which covers $S_*$.

For each $n \in \mathbb{N}$, the image $\{\ell_{2n+1, c} : c \in C\}$ of the compact space $C$ under the continuous map $c \mapsto \ell_{2n+1, c}$ is compact, so finitely many members of $\mathcal{U}$ cover it; intersecting each with the open star $S_n$ gives a finite open family $\mathcal{V}_{\mathrm{odd}, n}$ refining $\mathcal{U}$ and covering layer $2n + 1$. Similarly, for each $n \in \mathbb{N}$, the image $E_{n+1} = \{\ell_{2n+2, c} : c \in C\}$ is compact, and intersecting a finite subcover from $\mathcal{U}$ with the open set $E_{n+1}$ gives a finite open family $\mathcal{V}_{\mathrm{even}, n}$ refining $\mathcal{U}$ and covering $E_{n+1}$.

Set
$$\mathcal{V} = \mathcal{V}_* \cup \bigcup_{n \in \mathbb{N}} \mathcal{V}_{\mathrm{odd}, n} \cup \bigcup_{n \in \mathbb{N}} \mathcal{V}_{\mathrm{even}, n}.$$
Then $\mathcal{V}$ is an open cover of $X$ refining $\mathcal{U}$. Every member of $\mathcal{V}_{\mathrm{odd}, n}$ lies in $S_n$, so all its layer indices are at least $2n$; every member of $\mathcal{V}_{\mathrm{even}, n}$ lies in $E_{n+1}$, so its layer index is $2n + 2$. Any open set $N \subseteq X$ whose points all have layer index at most $B$ (or equal $p$) can meet $\mathcal{V}_{\mathrm{odd}, n}$ or $\mathcal{V}_{\mathrm{even}, n}$ only for $n \le B$, and therefore meets only finitely many members of $\mathcal{V}$. Since each point of $X$ lies in $S_*$, in some $E_k$, or in some $S_k$, every point has such an open neighbourhood. Thus $\mathcal{V}$ is locally finite, so $X$ is paracompact. $\blacksquare$
