---
value: true
status: lean
lean: TopologyByExample.ConcentricCircles.completelyNormalSpace
---
Let $S$ and $T$ be separated subsets of $X$, so that $\overline{S} \cap T = \emptyset = S \cap \overline{T}$.
We find disjoint neighbourhoods of $S$ and $T$. Let $S_1 = S \cap C_1$ and $T_1 = T \cap C_1$, and
for any subset $A \subseteq C_1$ write $\widetilde{A} = A \cup \rho(A)$ for the points of $X$ on
$A$ together with their radial projections on $C_2$.

Since [the inclusion of $C_1$ is continuous](results/inner-circle.md), the closure of $S_1$ in $C_1$
lies in $\overline{S}$, so it misses $T_1$; likewise the closure of $T_1$ in $C_1$ misses $S_1$. The
circle is [metrizable](../circle/metrizable.md), hence
[perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md) and so
[completely normal](../../theorems/perfectly-normal-implies-completely-normal.md); thus $S_1$ and
$T_1$ have disjoint neighbourhoods $U_0$ and $V_0$ in $C_1$.

For each $y \in S_1$, we have $y \notin \overline{T}$, so by the
[description of the neighbourhoods](results/neighbourhoods.md) there is a neighbourhood $W_y$ of $y$
in $C_1$ such that $\widetilde{W_y} \setminus \{\rho(y)\}$ is disjoint from $T$. Likewise, for each
$z \in T_1$ there is a neighbourhood $W'_z$ of $z$ in $C_1$ such that
$\widetilde{W'_z} \setminus \{\rho(z)\}$ is disjoint from $S$. Define
$$O_S = (S \cap C_2) \cup \bigcup_{y \in S_1} \bigl(\widetilde{W_y \cap U_0} \setminus \{\rho(y)\}\bigr)$$
and
$$O_T = (T \cap C_2) \cup \bigcup_{z \in T_1} \bigl(\widetilde{W'_z \cap V_0} \setminus \{\rho(z)\}\bigr).$$
Each is a neighbourhood of its set: every point of $C_2$ is isolated, and for $y \in S_1$ the set
$W_y \cap U_0$ is a neighbourhood of $y$ in $C_1$, so $\widetilde{W_y \cap U_0} \setminus \{\rho(y)\}$
is a neighbourhood of $y$ in $X$ (and similarly for $z \in T_1$).

The sets $O_S$ and $O_T$ are disjoint. A common point cannot lie in both $S \cap C_2$ and
$T \cap C_2$, since $S \cap T = \emptyset$. It cannot lie in $S \cap C_2$ and in
$\widetilde{W'_z \cap V_0} \setminus \{\rho(z)\}$ for any $z \in T_1$, by the choice of $W'_z$;
exchanging the roles of $S$ and $T$ rules out a common point in $T \cap C_2$ and
$\widetilde{W_y \cap U_0} \setminus \{\rho(y)\}$. Finally, $\widetilde{W_y \cap U_0}$ and
$\widetilde{W'_z \cap V_0}$ are disjoint for all $y \in S_1$ and $z \in T_1$, because
$U_0 \cap V_0 = \emptyset$ and $\rho : C_1 \to C_2$ is a bijection between disjoint sets. $\blacksquare$
