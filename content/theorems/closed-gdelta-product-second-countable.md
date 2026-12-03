---
name: Closed G-delta sets in a product with a second countable factor
kind: general
status: lean
lean: TopologyByExample.isGδ_closed_prod_of_secondCountable_right
concerns:
  properties: [second-countable, countably-metacompact]
---
## Statement

Suppose every closed subset of $X$ and every closed subset of $Y$ is a $G_\delta$ set, and $Y$ is [second countable](../properties/second-countable.md). Then every closed subset of $X \times Y$ is a $G_\delta$ set.

## Proof

Choose a countable open base $\mathcal{B}$ for $Y$. Let $F \subseteq X \times Y$ be closed and put $U = (X \times Y) \setminus F$. For each $B \in \mathcal{B}$, let $V_B \subseteq X$ be the union of all open sets $V \subseteq X$ satisfying $V \times B \subseteq U$. Each $V_B$ is open and $V_B \times B \subseteq U$. Conversely, every point $(x, y) \in U$ has a basic open neighbourhood $V \times B \subseteq U$ with $V \subseteq X$ open and $B \in \mathcal{B}$, so $(x, y) \in V_B \times B$. Thus
$$U = \bigcup_{B \in \mathcal{B}} (V_B \times B), \qquad F = \bigcap_{B \in \mathcal{B}} \bigl((X \times Y) \setminus (V_B \times B)\bigr).$$

For each $B \in \mathcal{B}$, the complement $(X \times Y) \setminus (V_B \times B)$ is the union of the preimages under the coordinate projections of the closed sets $X \setminus V_B$ and $Y \setminus B$. By hypothesis both closed sets are $G_\delta$ sets, so their continuous preimages are $G_\delta$ sets, and the union of two $G_\delta$ sets is a $G_\delta$ set (since $(\bigcap_m G_m) \cup (\bigcap_n H_n) = \bigcap_{m, n} (G_m \cup H_n)$). Because $\mathcal{B}$ is countable, $F$ is a countable intersection of $G_\delta$ sets and is therefore a $G_\delta$ set. $\blacksquare$
