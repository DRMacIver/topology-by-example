---
value: false
status: lean
lean: TopologyByExample.RationalKTopology.not_locallyConnectedSpace
---
Let $N$ be the open set obtained from $\mathbb{R}$ by deleting every nonzero rational; it is a neighbourhood of $0$. If the space were locally connected there would be a connected open set $C$ with $0 \in C \subseteq N$. Since the topology is finer than the Euclidean one, $C$ is connected in $\mathbb{R}$, so it is an interval. If $C$ contained a point $y \ne 0$ it would contain the interval between $0$ and $y$, hence a nonzero rational, which is not in $N$. So $C = \{0\}$. But $C = U \setminus B$ with $U$ a Euclidean neighbourhood of $0$, and $U$ contains an irrational $z \ne 0$, which lies in $C$. This is a contradiction. $\blacksquare$
