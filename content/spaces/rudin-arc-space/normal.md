---
value: true
status: lean
lean: instance
---
## Proof

Let $A$ and $B$ be disjoint closed subsets of $A(X)$. Because $v : X \to A(X)$ is continuous, the
vertex preimages $v^{-1}(A)$ and $v^{-1}(B)$ are disjoint closed subsets of $X$. Since
[Rudin’s Dowker space is normal](../rudin-dowker-space/normal.md), there exist disjoint open sets
$U_0, V_0 \subseteq X$ with $v^{-1}(A) \subseteq U_0$ and $v^{-1}(B) \subseteq V_0$.

Set $U_A = U_0$ and $U_B = V_0$; every $x \in U_A$ satisfies $v(x) \notin B$ and every $y \in U_B$
satisfies $v(y) \notin A$. Because $A(X) \setminus B$ is open, condition (4) yields for each
$x \in U_A$ an open neighbourhood $N_x \subseteq U_A$ of $x$ whose internal edges all miss $B$, and
condition (3) yields for each $u \in U_A$ and $w \in X \setminus \{u\}$ a width
$\varepsilon_A(u, w) \in (0, 1/4]$ such that $e(u, w; t) \notin B$ whenever
$t \le \varepsilon_A(u, w)$ and $e(w, u; t) \notin B$ whenever $1 - \varepsilon_A(u, w) \le t$
(taking half of the smaller open collar width from (3), capped at $1/4$). Symmetrically, working
with $A(X) \setminus A$ yields open neighbourhoods $M_y \subseteq U_B$ ($y \in U_B$) whose internal
edges miss $A$ and widths $\varepsilon_B(w, u) \in (0, 1/4]$ avoiding $A$ on the closed collars.

Define $O_A \subseteq A(X)$ to consist of all vertices $v(x)$ ($x \in U_A$) and all edge points
$e(u, w; t)$ such that either $u, w \in N_x$ for some $x \in U_A$, or $u \in U_A$ and
$t < \varepsilon_A(u, w)$, or $w \in U_A$ and $1 - \varepsilon_A(w, u) < t$. Define $O_B$
symmetrically from $U_B$, $(M_y)$, and $\varepsilon_B$. Both $O_A$ and $O_B$ satisfy conditions
(1)–(4) and are open in $A(X)$. They are disjoint: $U_A$ and $U_B$ are disjoint, no edge can have
both endpoints in $U_A$ while also having an endpoint in $U_B$ (or vice versa), and when
$u \in U_A$ and $w \in U_B$ the inequalities $t < \varepsilon_A(u, w) \le 1/4$ and
$3/4 \le 1 - \varepsilon_B(w, u) < t$ are incompatible.

For each edge $\alpha = (u, w) \in E(X)$, let $A_\alpha$, $B_\alpha$, $(O_A)_\alpha$, and
$(O_B)_\alpha$ denote the preimages of $A$, $B$, $O_A$, and $O_B$ in $(0, 1)$ under
$t \mapsto e(u, w; t)$. If $u, w \in M_y$ for some $y \in U_B$, then $A_\alpha = \emptyset$.
Otherwise $(O_B)_\alpha$ is contained in the closed subset of $(0, 1)$ formed by those $t$ with
$u \in U_B$ and $t \le \varepsilon_B(u, w)$ or $w \in U_B$ and $1 - \varepsilon_B(w, u) \le t$; by
the choice of $\varepsilon_B$, this closed set misses $A_\alpha$, so
$\overline{(O_B)_\alpha} \cap A_\alpha = \emptyset$ in $(0, 1)$. Symmetrically,
$\overline{(O_A)_\alpha} \cap B_\alpha = \emptyset$ in $(0, 1)$.

Since $(0, 1)$ is metrizable and hence normal, the disjoint closed sets $A_\alpha$ and $B_\alpha$
have disjoint open neighbourhoods $P_\alpha^0$ and $Q_\alpha^0$ in $(0, 1)$. Put
$$
P_\alpha = P_\alpha^0 \setminus \overline{(O_B)_\alpha}, \qquad
Q_\alpha = Q_\alpha^0 \setminus \overline{(O_A)_\alpha}.
$$
Each $P_\alpha$ and $Q_\alpha$ is open in $(0, 1)$, disjoint from the other, and contains
$A_\alpha$ and $B_\alpha$ respectively. Finally, set
$$
G_A = O_A \cup \bigcup_{\alpha \in E(X)} e(\alpha; P_\alpha), \qquad
G_B = O_B \cup \bigcup_{\alpha \in E(X)} e(\alpha; Q_\alpha).
$$
Because each open edge embeds openly, $G_A$ and $G_B$ are open in $A(X)$. They contain $A$ and $B$
respectively (vertices via $O_A, O_B$, edge points via $P_\alpha, Q_\alpha$). They are disjoint:
$O_A \cap O_B = \emptyset$, $e(\alpha; P_\alpha) \cap O_B = \emptyset$ because $P_\alpha$ avoids
$\overline{(O_B)_\alpha}$, symmetrically $O_A \cap e(\alpha; Q_\alpha) = \emptyset$, and
$e(\alpha; P_\alpha) \cap e(\beta; Q_\beta) = \emptyset$ for all $\alpha, \beta \in E(X)$.
$\blacksquare$
