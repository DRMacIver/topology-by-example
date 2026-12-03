---
value: false
status: lean
lean: TopologyByExample.HewittCondensedCorkscrew.isMeagre_univ
lean_proof: "fun h => h TopologyByExample.HewittCondensedCorkscrew.isMeagre_univ"
---
For each $n \in \mathbb{Z}$, the union $B_n$ of the $n$-th quadrants across all copies $T_i$ is [closed in $X$](results/bands.md), and the countably many sets $B_n$ cover $X$.

We show that each $B_n$ has empty interior. Suppose for contradiction that $U \subseteq B_n$ is a nonempty open set, and choose $x \in U$. In the copy $T_i$ with index $i = \Gamma(x, x)$, we have $q_i(a^+) = x \in U$. Since $q_i^{-1}(U)$ is an open neighbourhood of $a^+$ in $T_i$, it contains every quadrant $P_m$ of $T_i$ for all sufficiently large integers $m$. Choose $m > n + 1$ in this tail, and let $y$ be an ordinary point of $P_m$ off the glued edges (such as $(0, 0) \in P_m$). Because the gluing in $T_i$ only identifies points of $P_n$ with points of $P_{n-1}$ and $P_{n+1}$, the point $q_i(y)$ does not lie in $B_n$, contradicting $q_i(y) \in U \subseteq B_n$.

Thus every $B_n$ is closed and nowhere dense, so $X = \bigcup_{n \in \mathbb{Z}} B_n$ is meagre (not of second category). $\blacksquare$
