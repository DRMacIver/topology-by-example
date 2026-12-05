---
value: true
status: lean
lean: TopologyByExample.UltrafilterCantorChain.paracompactSpace
---
## Proof

Let $\mathcal{U}$ be an open cover of $X$. Choose $U_\infty \in \mathcal{U}$ with $\infty \in U_\infty$, and set $W_\infty = U_\infty \cap (\{\infty\} \cup \mathbb{N})$. By condition 2, the set $F = \{k \in \mathbb{N} : k \notin W_\infty\}$ is finite. For each $k \in F$, choose $U_k \in \mathcal{U}$ with $k \in U_k$ and set $W_k = U_k \cap \mathbb{N}$, which is open in $X$. Because $c \mapsto \ell_{0, c}$ is continuous on the compact space $C$, finitely many members of $\mathcal{U}$ cover $\{\ell_{0, c} : c \in C\}$; intersecting each with the open set $T_*$ yields a finite open family $\mathcal{V}_0$. Let $\mathcal{V}_* = \{W_\infty\} \cup \{W_k : k \in F\} \cup \mathcal{V}_0$, which is finite and covers $\{\infty\} \cup \mathbb{N} \cup \{\ell_{0, c} : c \in C\}$.

For each $n \in \mathbb{N}$, the set $O_n = \{\ell_{2n+1, c} : c \in C\}$ is compact, so intersecting a finite subcover from $\mathcal{U}$ with the open set $O_n$ gives a finite open family $\mathcal{V}_{\mathrm{odd}, n}$ refining $\mathcal{U}$ and covering $O_n$. Similarly, $\{\ell_{2n+2, c} : c \in C\}$ is compact, and intersecting a finite subcover from $\mathcal{U}$ with the open star $S_n$ gives a finite open family $\mathcal{V}_{\mathrm{even}, n}$ refining $\mathcal{U}$ and covering layer $2n + 2$.

Set
$$\mathcal{V} = \mathcal{V}_* \cup \bigcup_{n \in \mathbb{N}} \mathcal{V}_{\mathrm{odd}, n} \cup \bigcup_{n \in \mathbb{N}} \mathcal{V}_{\mathrm{even}, n}.$$
Then $\mathcal{V}$ is an open cover of $X$ refining $\mathcal{U}$. Every member of $\mathcal{V}_{\mathrm{odd}, n}$ or $\mathcal{V}_{\mathrm{even}, n}$ consists solely of points $\ell_{m, c}$ with $m \ge 2n + 1$. Consequently, any open set $N \subseteq X$ whose layer points all have index at most $B$ can meet $\mathcal{V}_{\mathrm{odd}, n}$ or $\mathcal{V}_{\mathrm{even}, n}$ only when $n \le B$, and thus meets only finitely many members of $\mathcal{V}$. Because every point of $X$ lies in $T_*$, in some $O_k$, or in some $S_k$, every point has such an open neighbourhood. Hence $\mathcal{V}$ is locally finite, so $X$ is paracompact. $\blacksquare$
