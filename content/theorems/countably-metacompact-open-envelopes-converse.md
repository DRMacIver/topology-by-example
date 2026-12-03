---
name: Countable metacompactness from open envelopes
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_open_envelopes
concerns:
  properties: [countably-metacompact]
---
## Statement

Suppose that every decreasing sequence $(F_n)_{n \in \mathbb{N}}$ of closed subsets of a space $X$ with $\bigcap_{n \in \mathbb{N}} F_n = \emptyset$ admits open sets $G_n \supseteq F_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. Then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $\mathcal{U}$ be a countable open cover of $X$. If $\mathcal{U}$ is empty, then $X$ is empty and $\mathcal{U}$ is already a point-finite open refinement of itself. Otherwise enumerate $\mathcal{U}$ (allowing repetitions if finite) as $(U_n)_{n \in \mathbb{N}}$, and put $F_n = X \setminus \bigcup_{i \le n} U_i$. The sets $F_n$ are closed and decreasing, and $\bigcap_{n \in \mathbb{N}} F_n = X \setminus \bigcup_{n \in \mathbb{N}} U_n = \emptyset$.

By hypothesis there exist open sets $G_n \supseteq F_n$ ($n \in \mathbb{N}$) with $\bigcap_{n \in \mathbb{N}} G_n = \emptyset$. Define
$$W_n = U_n \cap \bigcap_{i < n} G_i \qquad (n \in \mathbb{N}),$$
where the empty intersection for $n = 0$ is $X$, so $W_0 = U_0$. Each $W_n$ is open and satisfies $W_n \subseteq U_n$. For any $x \in X$, let $n_0$ be the least index with $x \in U_{n_0}$; then $x \in F_i \subseteq G_i$ for every $i < n_0$, so $x \in W_{n_0}$. Thus $\{W_n : n \in \mathbb{N}\}$ is an open refinement of $\mathcal{U}$. Finally, since $\bigcap_{i \in \mathbb{N}} G_i = \emptyset$, there is some $m \in \mathbb{N}$ with $x \notin G_m$, and then $x \notin W_n$ for every $n > m$; hence $x$ lies in at most $m + 1$ sets $W_n$. The refinement is therefore point-finite, so $X$ is countably metacompact. $\blacksquare$

Together with the [forward implication](countably-metacompact-decreasing-closed-sets.md), this gives a characterisation of countable metacompactness.
