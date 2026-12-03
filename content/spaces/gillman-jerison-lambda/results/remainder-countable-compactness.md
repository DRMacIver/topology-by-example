---
name: Countable compactness of the retained remainder
status: lean
lean: TopologyByExample.GillmanJerisonLambda.isCountablyCompact_remainder
---
## Statement

The subspace $\Lambda \setminus \mathbb{R}$ is countably compact.

## Proof

We show that every sequence $(q_i)_{i \in \mathbb{N}}$ in $\Lambda \setminus \mathbb{R}$ is contained in a compact subset of $\Lambda \setminus \mathbb{R}$, and therefore has a cluster point in $\Lambda \setminus \mathbb{R}$.

Since $\beta\mathbb{R}$ is compact Hausdorff, it is normal. For each $i \in \mathbb{N}$, we have $q_i \notin H$ and $H$ is closed in $\beta\mathbb{R}$, so there is an open neighbourhood $T_i$ of $H$ in $\beta\mathbb{R}$ with $q_i \notin \overline{T_i}^{\,\beta\mathbb{R}}$. Define an open subset $O$ of $\mathbb{R}$ by
$$
O = \bigcup_{n \in \mathbb{N}} \Bigl((n - 1, n + 1) \cap \bigcap_{i = 0}^{n} (T_i \cap \mathbb{R})\Bigr).
$$
Each $n \in \mathbb{N}$ lies in $H \subseteq T_i$ for all $i$, so $\mathbb{N} \subseteq O$.

Fix $i \in \mathbb{N}$. Every point $x \in O$ belongs to the $n$-th summand for some $n \in \mathbb{N}$: if $n \ge i$ then $x \in T_i$, while if $n < i$ then $x \in [-1, i + 1]$. Thus $O \subseteq T_i \cup [-1, i + 1]$ in $\beta\mathbb{R}$. Since $[-1, i + 1]$ is compact and hence closed in $\beta\mathbb{R}$, taking closures in $\beta\mathbb{R}$ gives $\overline{O}^{\,\beta\mathbb{R}} \subseteq \overline{T_i}^{\,\beta\mathbb{R}} \cup [-1, i + 1]$. Because $q_i \notin \overline{T_i}^{\,\beta\mathbb{R}}$ and $q_i \notin \mathbb{R}$, we have $q_i \notin \overline{O}^{\,\beta\mathbb{R}}$.

Since $\mathbb{R}$ is dense in $\beta\mathbb{R}$, we have $\overline{O}^{\,\beta\mathbb{R}} \cup \overline{\mathbb{R} \setminus O}^{\,\beta\mathbb{R}} = \beta\mathbb{R}$, so every $q_i$ lies in $\overline{\mathbb{R} \setminus O}^{\,\beta\mathbb{R}}$. Therefore the compact set $K = \overline{\{q_i : i \in \mathbb{N}\}}^{\,\beta\mathbb{R}}$ is contained in $\overline{\mathbb{R} \setminus O}^{\,\beta\mathbb{R}}$. Since $\mathbb{R} \setminus O$ and $\mathbb{N}$ are disjoint closed subsets of the normal space $\mathbb{R}$, their closures in $\beta\mathbb{R}$ are disjoint because [disjoint closed sets have disjoint compactification hulls](../../../theorems/disjoint-stone-cech-hulls.md); hence $K \cap H = \emptyset$ and $K \subseteq \Lambda$. Moreover, $K \subseteq \beta\mathbb{R} \setminus \mathbb{R}$ because $\beta\mathbb{R} \setminus \mathbb{R}$ is closed in $\beta\mathbb{R}$. Thus $K$ is a compact subset of $\Lambda \setminus \mathbb{R}$ containing all $q_i$, so $(q_i)$ has a cluster point in $\Lambda \setminus \mathbb{R}$. $\blacksquare$
