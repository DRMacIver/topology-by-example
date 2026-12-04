---
value: true
status: lean
lean: instance
---
## Proof

Let $F$ and $H$ be separated subsets of $B(X)$, so that $\overline{F} \cap H = \emptyset$ and
$F \cap \overline{H} = \emptyset$. By continuity of $v : X \to B(X)$,
$\overline{v^{-1}(F)} \subseteq v^{-1}(\overline{F})$ is disjoint from $v^{-1}(H)$, and
symmetrically $v^{-1}(F)$ is disjoint from $\overline{v^{-1}(H)}$. Since
[Nyikos’s diamond Dowker space is completely normal](../nyikos-diamond-dowker/completely-normal.md),
there exist disjoint open sets $U_0, V_0 \subseteq X$ with $v^{-1}(F) \subseteq U_0$ and
$v^{-1}(H) \subseteq V_0$.

Shrink these sets to
$$
U_F = U_0 \setminus v^{-1}(\overline{H}), \qquad
U_H = V_0 \setminus v^{-1}(\overline{F}).
$$
Then $U_F$ and $U_H$ are disjoint open subsets of $X$ containing $v^{-1}(F)$ and $v^{-1}(H)$
respectively, with $v(x) \notin \overline{H}$ for all $x \in U_F$ and $v(y) \notin \overline{F}$
for all $y \in U_H$. Because $B(X) \setminus \overline{H}$ is open, condition (4) yields for each
$x \in U_F$ an open neighbourhood $N_x \subseteq U_F$ of $x$ whose internal edges all miss
$\overline{H}$, and condition (3) yields for each $u \in U_F$ and $w \in X \setminus \{u\}$ a
radius $\varepsilon_F(u, w) \in (0, d_0 / 4]$ such that $e(u, w; s) \notin \overline{H}$ whenever
$d(s, p_0) \le \varepsilon_F(u, w)$ and $e(w, u; s) \notin \overline{H}$ whenever
$d(s, p_1) \le \varepsilon_F(u, w)$ (taking half of the smaller open collar radius from (3), capped
at $d_0 / 4$). Symmetrically, working with $B(X) \setminus \overline{F}$ yields open neighbourhoods
$M_y \subseteq U_H$ ($y \in U_H$) whose internal edges miss $\overline{F}$ and radii
$\varepsilon_H(w, u) \in (0, d_0 / 4]$ avoiding $\overline{F}$ on the closed collars.

Define $O_F \subseteq B(X)$ to consist of all vertices $v(x)$ ($x \in U_F$) and all edge points
$e(u, w; s)$ such that either $u, w \in N_x$ for some $x \in U_F$, or $u \in U_F$ and
$d(s, p_0) < \varepsilon_F(u, w)$, or $w \in U_F$ and $d(s, p_1) < \varepsilon_F(w, u)$. Define
$O_H$ symmetrically from $U_H$, $(M_y)$, and $\varepsilon_H$. Both $O_F$ and $O_H$ satisfy
conditions (1)–(4) and are open in $B(X)$. They are disjoint because $U_F \cap U_H = \emptyset$ and,
whenever $u \in U_F$ and $w \in U_H$, the inequalities $d(s, p_0) < \varepsilon_F(u, w) \le d_0 / 4$
and $d(s, p_1) < \varepsilon_H(w, u) \le d_0 / 4$ contradict the triangle inequality
$d_0 = d(p_0, p_1) \le d(s, p_0) + d(s, p_1)$.

For each edge $\alpha = (u, w) \in E(X)$, let $F_\alpha$, $H_\alpha$, $(O_F)_\alpha$, and
$(O_H)_\alpha$ denote the preimages of $F$, $H$, $O_F$, and $O_H$ in $A^\circ$ under
$s \mapsto e(u, w; s)$. If $u, w \in M_y$ for some $y \in U_H$, then $F_\alpha = \emptyset$ since
all points on $\alpha$ avoid $\overline{F} \supseteq F$. Otherwise $(O_H)_\alpha$ is contained in
the closed subset of $A^\circ$ formed by those $s$ with $u \in U_H$ and
$d(s, p_0) \le \varepsilon_H(u, w)$ or $w \in U_H$ and $d(s, p_1) \le \varepsilon_H(w, u)$; by the
choice of $\varepsilon_H$, this closed set misses $F_\alpha$, so
$\overline{(O_H)_\alpha} \cap F_\alpha = \emptyset$ in $A^\circ$. Symmetrically,
$\overline{(O_F)_\alpha} \cap H_\alpha = \emptyset$ in $A^\circ$.

By continuity of $s \mapsto e(u, w; s)$, the sets $F_\alpha$ and $H_\alpha$ are separated in
$A^\circ$. Since $A^\circ$ is metrizable and hence completely normal, there exist disjoint open
sets $P_\alpha^0, Q_\alpha^0 \subseteq A^\circ$ with $F_\alpha \subseteq P_\alpha^0$ and
$H_\alpha \subseteq Q_\alpha^0$. Put
$$
P_\alpha = P_\alpha^0 \setminus \overline{(O_H)_\alpha}, \qquad
Q_\alpha = Q_\alpha^0 \setminus \overline{(O_F)_\alpha}.
$$
Each $P_\alpha$ and $Q_\alpha$ is open in $A^\circ$, disjoint from the other, and contains
$F_\alpha$ and $H_\alpha$ respectively. Setting
$$
G_F = O_F \cup \bigcup_{\alpha \in E(X)} e(\alpha; P_\alpha), \qquad
G_H = O_H \cup \bigcup_{\alpha \in E(X)} e(\alpha; Q_\alpha)
$$
yields disjoint open neighbourhoods of $F$ and $H$ in $B(X)$: each open edge embeds openly,
$O_F \cap O_H = \emptyset$, $e(\alpha; P_\alpha) \cap O_H = \emptyset$ since $P_\alpha$ avoids
$\overline{(O_H)_\alpha}$, symmetrically $O_F \cap e(\alpha; Q_\alpha) = \emptyset$, and
$e(\alpha; P_\alpha) \cap e(\beta; Q_\beta) = \emptyset$ for all $\alpha, \beta \in E(X)$.
$\blacksquare$
