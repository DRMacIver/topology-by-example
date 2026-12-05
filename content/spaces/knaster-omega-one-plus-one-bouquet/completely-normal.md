---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOnePlusOneBouquet.completelyNormalSpace
---
## Proof

Let $A$ and $B$ be separated subsets of $B(D)$, so $\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. Because $\beta : D \to B(D)$ is continuous, $\beta^{-1}(A)$ and $\beta^{-1}(B)$ are separated subsets of $D$. Since [the closed ordinal space $[0, \omega_1]$](../omega-one-plus-one/index.md) is [linearly orderable](../omega-one-plus-one/linearly-orderable.md) and [linearly orderable spaces are completely normal](../../theorems/linearly-orderable-implies-completely-normal.md), there exist disjoint open sets $U_0, V_0 \subseteq D$ with $\beta^{-1}(A) \subseteq U_0$ and $\beta^{-1}(B) \subseteq V_0$.

For any subsets $X, Y \subseteq B(D)$ with $X \cap \overline{Y} = \emptyset$ and any open set $U_0 \subseteq D$ with $\beta^{-1}(X) \subseteq U_0$, we form a half-collar $O$ containing $X \cap (\{a\} \cup \beta(D))$ as follows. If $a \in X$, choose $0 < r < d_0 / 2$ with $A(r) \cap \overline{Y} = \emptyset$ and set $O_a = A(r / 2)$; otherwise set $O_a = \emptyset$. For each $x \in \beta^{-1}(X)$, choose an open neighbourhood $W_x \subseteq U_0$ of $x$ and $0 < \varepsilon_x < d_0 / 2$ with $N(W_x, \varepsilon_x) \cap \overline{Y} = \emptyset$, and set $O = O_a \cup \bigcup_{x \in \beta^{-1}(X)} N(W_x, \varepsilon_x / 2)$. For every $y \in D$ and every $z \in K^{\circ}$ with $\pi(y, z) \in Y$, we have $d(z, p) \ge r$ when $a \in X$, and every $x \in \beta^{-1}(X)$ with $y \in W_x$ satisfies $\varepsilon_x \le d(z, b_0)$, so every $w$ in the fibre trace of $O \setminus O_a$ over $y$ satisfies $d(w, b_0) < d(z, b_0) / 2$; hence $z$ does not lie in the closure in $K^{\circ}$ of $\{w \in K^{\circ} : \pi(y, w) \in O\}$.

Applying this construction to $(A, B, U_0)$ and $(B, A, V_0)$ gives open sets $O_A$ and $O_B$. They are disjoint because $a$ cannot belong to both $A$ and $B$, $A(d_0 / 4)$ and $N(D, d_0 / 4)$ are disjoint by the triangle inequality, and $N(U_0, d_0 / 4)$ and $N(V_0, d_0 / 4)$ are disjoint since $U_0 \cap V_0 = \emptyset$. For each $x \in D$, the fibre traces $A_x = \{z \in K^{\circ} : \pi(x, z) \in A\}$ and $B_x = \{z \in K^{\circ} : \pi(x, z) \in B\}$ are separated in the metrizable (hence completely normal) space $K^{\circ}$, so they have disjoint open neighbourhoods $P_x, Q_x \subseteq K^{\circ}$. Setting $P'_x = P_x \setminus \overline{\{z : \pi(x, z) \in O_B\}}$ and $Q'_x = Q_x \setminus \overline{\{z : \pi(x, z) \in O_A\}}$, the sets
$$
G_A = O_A \cup \bigcup_{x \in D} \pi(x, P'_x), \qquad G_B = O_B \cup \bigcup_{x \in D} \pi(x, Q'_x)
$$
are disjoint open neighbourhoods of $A$ and $B$ in $B(D)$. $\blacksquare$
