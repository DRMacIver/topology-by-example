---
value: true
status: lean
lean: TopologyByExample.KnasterOmegaOneBouquet.completelyNormalSpace
---
## Proof

Let $A$ and $B$ be separated subsets of $B(D)$, meaning $\overline{A} \cap B = \emptyset$ and $A \cap \overline{B} = \emptyset$. Because $\beta : D \to B(D)$ is continuous, $\beta^{-1}(A)$ and $\beta^{-1}(B)$ are separated subsets of $D$. Since [the first uncountable ordinal](../omega-one/index.md) is [linearly orderable](../omega-one/linearly-orderable.md) and [linearly orderable spaces are completely normal](../../theorems/linearly-orderable-implies-completely-normal.md), there exist disjoint open sets $U_0, V_0 \subseteq D$ with $\beta^{-1}(A) \subseteq U_0$ and $\beta^{-1}(B) \subseteq V_0$.

We use a general one-sided half-collar construction: for any subsets $X, Y \subseteq B(D)$ with $X \cap \overline{Y} = \emptyset$ and any open set $U_0 \subseteq D$ with $\beta^{-1}(X) \subseteq U_0$, there is an open set $O \subseteq B(D)$ containing $X \cap (\{a\} \cup \beta(D))$ such that every point of $O$ lies either in $A(d_0 / 4)$ (only when $a \in X$) or in $N(U_0, d_0 / 4)$, and for every $x \in D$ the closure of $\{z \in K^{\circ} : \pi(x, z) \in O\}$ in $K^{\circ}$ is disjoint from $\{z \in K^{\circ} : \pi(x, z) \in Y\}$. Indeed, if $a \in X$, pick $0 < r < d_0 / 2$ with $A(r) \cap \overline{Y} = \emptyset$ and set $O_a = A(r / 2)$ (otherwise $O_a = \emptyset$). For each $x \in \beta^{-1}(X)$, pick an open neighbourhood $W_x \subseteq U_0$ of $x$ and $0 < \varepsilon_x < d_0 / 2$ with $N(W_x, \varepsilon_x) \cap \overline{Y} = \emptyset$, and set $O = O_a \cup \bigcup_{x \in \beta^{-1}(X)} N(W_x, \varepsilon_x / 2)$. For any $y \in D$ and any $z \in K^{\circ}$ with $\pi(y, z) \in Y$, we have $d(z, p) \ge r$ when $a \in X$, and every $x \in \beta^{-1}(X)$ with $y \in W_x$ satisfies $\varepsilon_x \le d(z, b_0)$, so every $w$ in the fibre trace of $O \setminus O_a$ over $y$ satisfies $d(w, b_0) < d(z, b_0) / 2$; hence $z$ does not lie in the closure of the fibre trace of $O$ in $K^{\circ}$.

Applying this construction to $(A, B, U_0)$ and $(B, A, V_0)$ yields open sets $O_A$ and $O_B$. They are disjoint: $a$ cannot lie in both $A$ and $B$, $A(d_0 / 4)$ and $N(D, d_0 / 4)$ are disjoint by the triangle inequality, and $N(U_0, d_0 / 4)$ and $N(V_0, d_0 / 4)$ are disjoint because $U_0 \cap V_0 = \emptyset$. For each $x \in D$, the fibre traces $A_x = \{z \in K^{\circ} : \pi(x, z) \in A\}$ and $B_x = \{z \in K^{\circ} : \pi(x, z) \in B\}$ are separated in the metrizable (hence completely normal) space $K^{\circ}$, so they have disjoint open neighbourhoods $P_x, Q_x \subseteq K^{\circ}$. Setting $P'_x = P_x \setminus \overline{\{z : \pi(x, z) \in O_B\}}$ and $Q'_x = Q_x \setminus \overline{\{z : \pi(x, z) \in O_A\}}$, the sets
$$
G_A = O_A \cup \bigcup_{x \in D} \pi(x, P'_x), \qquad G_B = O_B \cup \bigcup_{x \in D} \pi(x, Q'_x)
$$
are disjoint open neighbourhoods of $A$ and $B$ in $B(D)$. $\blacksquare$
