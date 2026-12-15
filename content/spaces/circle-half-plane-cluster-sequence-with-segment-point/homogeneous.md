---
value: false
status: lean
lean: TopologyByExample.Spaces.CircleHalfPlaneClusterSequenceWithSegmentPoint.Space.not_homogeneousSpace
---
The south pole $s = (0, -2) \in S^1$ lies outside the Euclidean-closed set $D \cup \{z\}$, so
small Euclidean balls around $s$ miss $D \cup \{z\}$ and form a countable neighbourhood base at $s$
in $\tau$. By contrast, $d_0$ has no countable neighbourhood base: given any countable decreasing
family $(U_j)_{j \in \mathbb{N}}$ of neighbourhoods of $d_0$, choosing a strictly increasing
sequence $0 < k_0 < k_1 < \dots$ with $d_{k_j} \in \operatorname{int}_\tau(U_j)$ and picking
$y_j \in U_j \cap B_E(d_{k_j}, 1/4) \setminus \{d_{k_j}\}$ gives a $1/2$-separated, hence
Euclidean-closed, set $Y = \{y_j : j \in \mathbb{N}\}$ missing $D \cup B \cup \{z\}$, so
$E \setminus Y \in \tau$ is a neighbourhood of $d_0$ containing no $U_j$. Hence no
autohomeomorphism maps $s$ to $d_0$. $\blacksquare$
