---
name: Ishikawa's closed-sequence criterion for countable paracompactness
kind: general
status: lean
lean: TopologyByExample.countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty
concerns:
  properties: [countably-paracompact]
---
## Statement

A space $X$ is [countably paracompact](../properties/countably-paracompact.md) if and only if every decreasing sequence $(F_n)_{n \in \mathbb{N}}$ of closed subsets of $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$ has open supersets $G_n \supseteq F_n$ ($n \in \mathbb{N}$) satisfying $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$.

## Proof

*If $X$ is countably paracompact.* The [decreasing closed-set theorem for countably paracompact spaces](countably-paracompact-decreasing-closed-sets.md) supplies the required open supersets.

*If every such decreasing closed sequence has open supersets whose closures have empty intersection.* Let $\mathcal{U}$ be a countable open cover of $X$. If $\mathcal{U}$ is empty, then $X$ is empty and $\mathcal{U}$ is already a locally finite open refinement of itself. Otherwise enumerate $\mathcal{U}$ (allowing repetitions if finite) as $(U_n)_{n \in \mathbb{N}}$, and put $F_n = X \setminus \bigcup_{i \le n} U_i$. The sets $F_n$ are closed and decreasing with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$, so by assumption there exist open sets $G_n \supseteq F_n$ with $\bigcap_{n \in \mathbb{N}} \overline{G_n} = \emptyset$. Define
$$W_0 = U_0, \qquad W_{n+1} = U_{n+1} \cap \bigcap_{i \le n} G_i.$$
Each $W_n$ is open and satisfies $W_n \subseteq U_n$. For any $x \in X$, if $n_0$ is the least index with $x \in U_{n_0}$, then $x \in F_i \subseteq G_i$ for all $i < n_0$, so $x \in W_{n_0}$. Hence $\{W_n : n \in \mathbb{N}\}$ is an open refinement of $\mathcal{U}$.

Moreover, for each $x \in X$ there is $m \in \mathbb{N}$ with $x \notin \overline{G_m}$. The open neighbourhood $X \setminus \overline{G_m}$ of $x$ is disjoint from $G_m$ and therefore disjoint from $W_n$ for every $n > m$, so it meets at most the $m + 1$ sets $W_0, \dots, W_m$. Thus the refinement is locally finite, and $X$ is countably paracompact. $\blacksquare$
