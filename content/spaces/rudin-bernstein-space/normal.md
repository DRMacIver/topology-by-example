---
value: true
status: lean
lean: instance
---
## Proof

Let $F$ and $H$ be disjoint closed subsets of $B(X)$. Because $v : X \to B(X)$ is continuous, the
vertex preimages $v^{-1}(F)$ and $v^{-1}(H)$ are disjoint closed subsets of $X$. Since
[Rudin’s Dowker space is normal](../rudin-dowker-space/normal.md), there exist disjoint open sets
$U_0, V_0 \subseteq X$ with $v^{-1}(F) \subseteq U_0$ and $v^{-1}(H) \subseteq V_0$.

Set $U_F = U_0$ and $U_H = V_0$; every $x \in U_F$ satisfies $v(x) \notin H$ and every $y \in U_H$
satisfies $v(y) \notin F$. Because $B(X) \setminus H$ is open, condition (4) yields for each
$x \in U_F$ an open neighbourhood $N_x \subseteq U_F$ of $x$ whose internal edges all miss $H$, and
condition (3) yields for each $u \in U_F$ and $w \in X \setminus \{u\}$ a radius
$\varepsilon_F(u, w) \in (0, d_0 / 4]$ such that $e(u, w; s) \notin H$ whenever
$d(s, p_0) \le \varepsilon_F(u, w)$ and $e(w, u; s) \notin H$ whenever
$d(s, p_1) \le \varepsilon_F(u, w)$ (taking half of the smaller open collar radius from (3), capped
at $d_0 / 4$). Symmetrically, working with $B(X) \setminus F$ yields open neighbourhoods
$M_y \subseteq U_H$ ($y \in U_H$) whose internal edges miss $F$ and radii
$\varepsilon_H(w, u) \in (0, d_0 / 4]$ avoiding $F$ on the closed collars.

Define $O_F \subseteq B(X)$ to consist of all vertices $v(x)$ ($x \in U_F$) and all edge points
$e(u, w; s)$ such that either $u, w \in N_x$ for some $x \in U_F$, or $u \in U_F$ and
$d(s, p_0) < \varepsilon_F(u, w)$, or $w \in U_F$ and $d(s, p_1) < \varepsilon_F(w, u)$. Define
$O_H$ symmetrically from $U_H$, $(M_y)$, and $\varepsilon_H$. Both $O_F$ and $O_H$ satisfy
conditions (1)–(4) and are open in $B(X)$. They are disjoint: $U_F$ and $U_H$ are disjoint, no edge
can have both endpoints in $U_F$ while also having an endpoint in $U_H$ (or vice versa), and when
$u \in U_F$ and $w \in U_H$ the inequalities $d(s, p_0) < \varepsilon_F(u, w) \le d_0 / 4$ and
$d(s, p_1) < \varepsilon_H(w, u) \le d_0 / 4$ contradict the triangle inequality
$d_0 = d(p_0, p_1) \le d(s, p_0) + d(s, p_1)$.

For each edge $\alpha = (u, w) \in E(X)$, let $F_\alpha$, $H_\alpha$, $(O_F)_\alpha$, and
$(O_H)_\alpha$ denote the preimages of $F$, $H$, $O_F$, and $O_H$ in $A^\circ$ under
$s \mapsto e(u, w; s)$. If $u, w \in M_y$ for some $y \in U_H$, then $F_\alpha = \emptyset$.
Otherwise $(O_H)_\alpha$ is contained in the closed subset of $A^\circ$ formed by those $s$ with
$u \in U_H$ and $d(s, p_0) \le \varepsilon_H(u, w)$ or $w \in U_H$ and
$d(s, p_1) \le \varepsilon_H(w, u)$; by the choice of $\varepsilon_H$, this closed set misses
$F_\alpha$, so $\overline{(O_H)_\alpha} \cap F_\alpha = \emptyset$ in $A^\circ$. Symmetrically,
$\overline{(O_F)_\alpha} \cap H_\alpha = \emptyset$ in $A^\circ$.

Since $A^\circ$ is metrizable and hence normal, the disjoint closed sets $F_\alpha$ and $H_\alpha$
have disjoint open neighbourhoods $P_\alpha^0$ and $Q_\alpha^0$ in $A^\circ$. Put
$$
P_\alpha = P_\alpha^0 \setminus \overline{(O_H)_\alpha}, \qquad
Q_\alpha = Q_\alpha^0 \setminus \overline{(O_F)_\alpha}.
$$
Each $P_\alpha$ and $Q_\alpha$ is open in $A^\circ$, disjoint from the other, and contains
$F_\alpha$ and $H_\alpha$ respectively. Finally, set
$$
G_F = O_F \cup \bigcup_{\alpha \in E(X)} e(\alpha; P_\alpha), \qquad
G_H = O_H \cup \bigcup_{\alpha \in E(X)} e(\alpha; Q_\alpha).
$$
Because each open edge embeds openly, $G_F$ and $G_H$ are open in $B(X)$. They contain $F$ and $H$
respectively (vertices via $O_F, O_H$, edge points via $P_\alpha, Q_\alpha$). They are disjoint:
$O_F \cap O_H = \emptyset$, $e(\alpha; P_\alpha) \cap O_H = \emptyset$ because $P_\alpha$ avoids
$\overline{(O_H)_\alpha}$, symmetrically $O_F \cap e(\alpha; Q_\alpha) = \emptyset$, and
$e(\alpha; P_\alpha) \cap e(\beta; Q_\beta) = \emptyset$ for all $\alpha, \beta \in E(X)$.
$\blacksquare$
