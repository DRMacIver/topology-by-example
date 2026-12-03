---
name: Countable closed covers by countably metacompact subspaces
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_countable_closed_cover
concerns:
  properties: [countably-metacompact]
---
## Statement

If a space $X$ is covered by a sequence $(C_k)_{k \in \mathbb{N}}$ of closed [countably metacompact](../properties/countably-metacompact.md) subspaces, then $X$ is countably metacompact.

## Proof

If $X$ is empty, any cover of $X$ is refined by itself, so $X$ is countably metacompact. Otherwise, let $\mathcal{U}$ be a countable open cover of $X$. Since $X$ is nonempty, $\mathcal{U}$ is nonempty, so we may enumerate it (allowing repetitions if finite) as $(U_i)_{i \in \mathbb{N}}$, and put $V_n = \bigcup_{i \le n} U_i$. The sets $V_n$ are open and increasing with $\bigcup_{n \in \mathbb{N}} V_n = X$.

For each $k \in \mathbb{N}$, the sets $C_k \setminus V_n$ ($n \in \mathbb{N}$) form a decreasing sequence of closed subsets of $C_k$ with empty intersection. Because $C_k$ is countably metacompact, the [open-superset criterion for countably metacompact spaces](countably-metacompact-decreasing-closed-sets.md) yields relatively open subsets $G_{k, n} \subseteq C_k$ with $C_k \setminus V_n \subseteq G_{k, n}$ and $\bigcap_{n \in \mathbb{N}} G_{k, n} = \emptyset$. Their complements $K_{k, n} = C_k \setminus G_{k, n}$ are closed in $C_k$, hence closed in $X$ (as $C_k$ is closed in $X$); they satisfy $K_{k, n} \subseteq V_n$ and $\bigcup_{n \in \mathbb{N}} K_{k, n} = C_k$.

For each $n \in \mathbb{N}$, define
$$L_n = \bigcup_{k \le n,\; j \le n} K_{k, j}.$$
Each $L_n$ is closed in $X$ as a finite union of closed sets, and $L_n \subseteq V_n$ because $K_{k, j} \subseteq V_j \subseteq V_n$ for all $j \le n$. Moreover, $\bigcup_{n \in \mathbb{N}} L_n = X$: every $x \in X$ lies in some $C_k$, hence in some $K_{k, j}$, and hence in $L_{\max(k, j)}$.

Set $W_i = U_i \setminus \bigcup_{j < i} L_j$ for each $i \in \mathbb{N}$. Each $W_i$ is open and satisfies $W_i \subseteq U_i$. Given $x \in X$, let $i_0$ be the least index with $x \in U_{i_0}$; then $x \notin V_j$ and hence $x \notin L_j$ for all $j < i_0$, so $x \in W_{i_0}$. Thus $\{W_i : i \in \mathbb{N}\}$ is an open refinement of $\mathcal{U}$. Finally, picking $n$ with $x \in L_n$, we have $x \notin W_i$ for every $i > n$, so $x$ lies in at most $n + 1$ sets $W_i$. Therefore the refinement is point-finite, and $X$ is countably metacompact. $\blacksquare$
