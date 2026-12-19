---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.biconnectedSpace
---
Each $\iota_b(Y)$ is connected, because [$Y$ is](../cantor-tree-metric-amalgam/biconnected.md), and contains $K$, so $X$
is connected. The fibres of $\pi$ are totally disconnected: the fibre over $k \in K$ is a point, the
fibre $\{\iota_b(y) : b \in B\}$ over $y \notin P$ is discrete, and the fibre over $y_0$ is $B$,
and the corkscrew is [totally separated](../deleted-rational-bernstein-niemytzki-corkscrew/totally-separated.md), hence totally disconnected. So a connected set $E \subseteq X$ with at least two points has a connected image
$\pi(E)$ with at least two points. Given two such sets, their images
[meet in a point $k$ of $K$](../cantor-tree-metric-amalgam/biconnected.md), and $\pi^{-1}(k) = \{k\}$, so the sets
themselves meet in $k$. Hence $X$ is not the union of two disjoint connected sets each with at least
two points. $\blacksquare$
