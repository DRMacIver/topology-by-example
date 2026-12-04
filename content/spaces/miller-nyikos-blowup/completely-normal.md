---
value: true
status: lean
lean: TopologyByExample.MillerNyikosBlowUp.completelyNormalSpace
lean_proof: TopologyByExample.MillerNyikosBlowUp.completelyNormalSpace required_pos_diamond
---
## Proof

Let $A, B \subseteq X(D)$ be disjoint closed sets (or, for complete normality, separated sets with $\overline{A} \cap B = A \cap \overline{B} = \emptyset$). Their preimages $A_D, B_D$ in the closed fibre $D$ are disjoint closed (respectively separated) sets in $D$, so by normality (respectively complete normality) of $D$ there exist disjoint open sets $U_0, V_0 \subseteq D$ with $A_D \subseteq U_0$ and $B_D \subseteq V_0$.

For each $y \in A_D$, since $(p, (y, 1)) \notin \overline{B}$, choose an open neighbourhood $V_y \subseteq U_0$ of $y$ in $D$ and $\varepsilon_y \in (0, \frac{1}{2})$ such that the collar
$$
O_y = \{(x, (d, t)) \in X(D) : d(x, p) < \varepsilon_y,\; d \in V_y,\; t > 1 - \varepsilon_y\}
$$
is disjoint from $B$, and let $G_A^0$ be the union of the half-radius collars with $\varepsilon_y / 2$ in place of $\varepsilon_y$. Define $G_B^0$ symmetrically from $B_D$ and $V_0$. Then $G_A^0$ and $G_B^0$ are open, contain $A$ and $B$ on the fibre over $p$, and are disjoint because $U_0 \cap V_0 = \emptyset$.

We verify that $\overline{G_A^0} \cap (B \cap \Gamma) = \emptyset$. Every point of $G_A^0$ has radius strictly below $\frac{1}{4}$ and cone height strictly above $\frac{3}{4}$. Thus any $z = (x, g(x)) \in \overline{G_A^0} \cap \Gamma$ has $0 < t = d(x, p) \le \frac{1}{4} < 1$ and height $h = \mathrm{height}(g(x)) \ge \frac{3}{4} > 0$, so $t$ lies strictly inside a single interval $(\frac{1}{k+2}, \frac{1}{k+1})$ where $g$ stays on the single ray $q_{v_k}$. An open neighbourhood of $z$ within that interval satisfying $d(x', p) > t/2$, positive height, and (when $h < 1$) height $< 1 - (1 - h)/2$ meets $G_A^0$ at some $z' = (x', g(x'))$ on the same ray $q_{v_k}$. The witness $y \in A_D$ for $z' \in G_A^0$ then satisfies $q_{v_k} \in V_y$, $t < 2 d(x', p) < \varepsilon_y$, and $h > 1 - \varepsilon_y$, placing $z \in O_y$ and contradicting $z \in B$. By the same argument $\overline{G_B^0} \cap (A \cap \Gamma) = \emptyset$.

Since $\Gamma \cong M \setminus \{p\}$ is metrizable, it is completely normal, so $A \cap \Gamma$ and $B \cap \Gamma$ have disjoint open neighbourhoods $P, Q \subseteq \Gamma$. Then $G_A = G_A^0 \cup (P \setminus \overline{G_B^0})$ and $G_B = G_B^0 \cup (Q \setminus \overline{G_A^0})$ are disjoint open neighbourhoods of $A$ and $B$ in $X(D)$. $\blacksquare$
