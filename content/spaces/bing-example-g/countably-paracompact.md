---
value: true
status: lean
lean: instance
---
Let $\{U_n : n \in \mathbb{N}\}$ be a countable open cover of $X$. For each $r \in \mathbb{R}$, let $n(r) \in \mathbb{N}$ be the least index such that $x_r \in U_{n(r)}$, and for each $n \in \mathbb{N}$ put $A_n = \{r \in \mathbb{R} : n(r) = n\} \in P$. The sets $A_n$ ($n \in \mathbb{N}$) partition $\mathbb{R}$.

For each $n \in \mathbb{N}$, define
$$V_n = U_n \cap C^+(A_n) \cap \bigcap_{k < n} C^-(A_k).$$
Each $V_n$ is open in $X$ and satisfies $V_n \subseteq U_n$. The sets $V_n$ ($n \in \mathbb{N}$) are pairwise disjoint: if $m < n$ and $y \in V_m \cap V_n$, then $y \in C^+(A_m)$ gives $y(A_m) = 1$ whereas $y \in C^-(A_m)$ gives $y(A_m) = 0$, a contradiction. Their union covers $M$: for each $r \in \mathbb{R}$ with $m = n(r)$, we have $x_r \in U_m$, $r \in A_m$ (so $x_r \in C^+(A_m)$), and $r \notin A_k$ for all $k < m$ (so $x_r \in C^-(A_k)$), hence $x_r \in V_m$.

Let $W = X \setminus \bigcup_{n \in \mathbb{N}} V_n$. Every $y \in W$ lies outside $M$ and is therefore isolated, so $\{y\}$ is open and contained in some $U_k$. The collection
$$\mathcal{V} = \{V_n : n \in \mathbb{N}\} \cup \{\{y\} : y \in W\}$$
is a partition of $X$ into open sets refining $\{U_n : n \in \mathbb{N}\}$. Every point of $X$ belongs to a unique member of $\mathcal{V}$, which is an open neighbourhood meeting only itself; hence $\mathcal{V}$ is locally finite, and $X$ is countably paracompact. $\blacksquare$
