---
value: false
status: lean
lean: TopologyByExample.CircleHalfPlaneCluster.Space.not_firstCountableTopology
---
Suppose $d_0$ had a countable decreasing neighbourhood base $(U_j)_{j \in \mathbb{N}}$. Since each
$U_j$ contains all but finitely many points of $D$, we may choose a strictly increasing sequence
$0 < k_0 < k_1 < \dots$ with $d_{k_j} \in \operatorname{int}_\tau(U_j)$ for every $j$. For each
$j$, pick a point $y_j \in U_j \cap B_E(d_{k_j}, 1/4) \setminus \{d_{k_j}\}$. The set
$Y = \{y_j : j \in \mathbb{N}\}$ is $1/2$-separated, hence Euclidean-closed, and misses $D$. Thus
$V = E \setminus Y$ is a $\tau$-open neighbourhood of $d_0$ containing no $U_j$, a contradiction.
$\blacksquare$
