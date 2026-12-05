---
value: true
status: lean
lean: TopologyByExample.S2MillerRefinements.MillerFranklinPower.normalSpace
lean_proof: TopologyByExample.S2MillerRefinements.MillerFranklinPower.normalSpace required_pos_ch
---
## Proof

Let $A, B \subseteq X$ be disjoint closed sets. Because $D$ is embedded as a closed subspace of $X$ and [the countable power of the Franklin–Rajagopalan space is normal](../franklin-rajagopalan-power/normal.md), there exist disjoint open sets $U_0, V_0 \subseteq D$ with $A \cap D \subseteq U_0$ and $B \cap D \subseteq V_0$.

For each $x \in A \cap D$, choose an open neighbourhood $U_x \subseteq U_0$ of $x$, a radius $\varepsilon_x > 0$, and a scale function $s_x : \mathbb{N}^2 \to (0, 1]$ such that $C(U_x, \varepsilon_x, s_x) \cap B = \emptyset$, and define $O_A = \bigcup_{x \in A \cap D} C(U_x, \varepsilon_x / 2, s_x / 2)$. Construct $O_B = \bigcup_{y \in B \cap D} C(V_y, \delta_y / 2, t_y / 2)$ symmetrically from $B \cap D$ inside $V_0$. Since $U_0 \cap V_0 = \emptyset$ and the annuli are pairwise disjoint, $O_A$ and $O_B$ are disjoint open sets in $X$.

Every $z \in B \cap M^{\circ}$ avoids $\overline{O_A}^X$: if $z$ lies outside every annulus then an open ball around $z$ stays clear of $O_A$, while if $z \in A_{\langle n, k \rangle}$ then every $x \in A \cap D$ contributing a ball inside $A_{\langle n, k \rangle}$ to $O_A$ avoids $z$ at scale $s_x(n, k)$ and radius $\varepsilon_x$, so the halved scale $s_x(n, k) / 2$ and halved radius $\varepsilon_x / 2$ keep $O_A \cap A_{\langle n, k \rangle}$ bounded away from $z$. Symmetrically, $A \cap \overline{O_B}^X = \emptyset$. Because $M^{\circ}$ is metrizable and hence normal, the disjoint closed sets $A \cap M^{\circ}$ and $B \cap M^{\circ}$ of $M^{\circ}$ have disjoint open neighbourhoods $P, Q \subseteq M^{\circ}$. Then $G_A = O_A \cup (P \setminus \overline{O_B}^X)$ and $G_B = O_B \cup (Q \setminus \overline{O_A}^X)$ are disjoint open neighbourhoods of $A$ and $B$ in $X$. $\blacksquare$
