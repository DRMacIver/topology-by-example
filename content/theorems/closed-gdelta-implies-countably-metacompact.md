---
name: Spaces whose closed sets are G-delta are countably metacompact
kind: general
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_closed_gdelta
concerns:
  properties: [countably-metacompact]
---
## Statement

If every closed subset of a space $X$ is a $G_\delta$ set, then $X$ is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Taking complements, every open subset of $X$ is a countable union of closed sets. Let $\mathcal{U}$ be a countable open cover of $X$. If $\mathcal{U}$ is empty (so $X$ is empty), the empty family is a point-finite open refinement. Otherwise, write each $U \in \mathcal{U}$ as a countable union $\bigcup_{k \in \mathbb{N}} F_{U, k}$ of closed sets. Because $\mathcal{U}$ is nonempty and countable, $\mathcal{U} \times \mathbb{N}$ is countably infinite, so we may enumerate these pairs to obtain sequences $(F_i)_{i \in \mathbb{N}}$ of closed sets and $(U_i)_{i \in \mathbb{N}}$ of members of $\mathcal{U}$ with $F_i \subseteq U_i$ and $\bigcup_{i \in \mathbb{N}} F_i = X$.

For each $i \in \mathbb{N}$, define
$$V_i = U_i \setminus \bigcup_{j < i} F_j.$$
Each $V_i$ is open (since $\bigcup_{j < i} F_j$ is a finite union of closed sets) and satisfies $V_i \subseteq U_i$. Every point $x \in X$ belongs to $F_i$ for a least index $i \in \mathbb{N}$; then $x \in U_i$ and $x \notin F_j$ for all $j < i$, so $x \in V_i$. Moreover, $x \notin V_k$ for all $k > i$, so $x$ belongs only to sets $V_k$ with $k \le i$ (finitely many). Thus $\{V_i : i \in \mathbb{N}\}$ is a point-finite open refinement of $\mathcal{U}$. $\blacksquare$
