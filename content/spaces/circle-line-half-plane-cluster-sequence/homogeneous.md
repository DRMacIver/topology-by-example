---
value: false
status: lean
lean: TopologyByExample.CircleLineHalfPlaneCluster.Space.not_homogeneousSpace
---
The point $p_1 = (0, 0, 1) \in L$ lies outside the Euclidean-closed set $D$, so small Euclidean
balls around $p_1$ miss $D$ and form a countable neighbourhood base at $p_1$ in $\tau$. On the
other hand, $d_0$ has no countable neighbourhood base: given any countable decreasing family
$(U_j)_{j \in \mathbb{N}}$ of neighbourhoods of $d_0$, choosing a strictly increasing sequence
$0 < k_0 < k_1 < \dots$ with $d_{k_j} \in \operatorname{int}_\tau(U_j)$ and picking
$y_j \in U_j \cap B_E(d_{k_j}, 1/4) \setminus \{d_{k_j}\}$ gives a $1/2$-separated, hence
Euclidean-closed, set $Y = \{y_j : j \in \mathbb{N}\}$ missing $D$, so $E \setminus Y \in \tau$ is
a neighbourhood of $d_0$ containing no $U_j$. Hence no autohomeomorphism maps $p_1$ to $d_0$.
$\blacksquare$
