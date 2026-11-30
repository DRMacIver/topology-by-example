---
value: true
status: lean
lean: TopologyByExample.ConcentricCircles.completelyNormalSpace
---
Let $S$ and $T$ be separated subsets of $X$: $\overline{S} \cap T = \varnothing = S \cap \overline{T}$.
We find disjoint neighbourhoods of $S$ and $T$. Let $S_1 = S \cap C_1$ and $T_1 = T \cap C_1$.

Since [the inclusion of $C_1$ is continuous](results/inner-circle.md), the closure of $S_1$ in $C_1$
lies in $\overline{S}$, so it misses $T_1$; likewise the closure of $T_1$ in $C_1$ misses $S_1$. The
circle is [metrizable](../circle/metrizable.md), hence
[perfectly normal](../../theorems/metrizable-implies-perfectly-normal.md) and so
[completely normal](../../theorems/perfectly-normal-implies-completely-normal.md); so $S_1$ and $T_1$ have disjoint neighbourhoods
$U_0$ and $V_0$ in $C_1$.

For $y \in S_1$, the point $y$ is not in $\overline{T}$, so by the
[description of the neighbourhoods](results/neighbourhoods.md) there is a neighbourhood $W_y$ of $y$
in $C_1$ such that no point over $W_y$ other than $\rho(y)$ lies in $T$. Likewise, for $y \in T_1$
there is $W'_y$ such that no point over $W'_y$ other than $\rho(y)$ lies in $S$. Let $O_S$ be the
union of $S \cap C_2$ and, for $y \in S_1$, of the points over $W_y \cap U_0$ other than $\rho(y)$;
define $O_T$ in the same way from $T \cap C_2$, the sets $W'_y$ and $V_0$. Each is a neighbourhood
of its set, since the outer points are isolated.

They are disjoint. A point in both cannot lie in $S \cap C_2$ and $T \cap C_2$, as $S \cap T =
\varnothing$. It cannot lie in $S \cap C_2$ and over some $W'_z$ while differing from $\rho(z)$, by
the choice of $W'_z$; symmetrically for $T$. And it cannot lie over $W_y \cap U_0$ and over
$W'_z \cap V_0$, as $U_0 \cap V_0 = \varnothing$. $\blacksquare$
