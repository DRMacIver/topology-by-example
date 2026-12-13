---
value: false
status: lean
lean: TopologyByExample.ProximalSpace.not_michael
---
Let $A$ be the [closed rational set](results/rationals-closed-not-g-delta.md). Suppose a winning strategy exists. As in the [countable-base argument](../../theorems/proximal-separable-implies-second-countable.md), use histories from $A$ to produce countably many open symmetric entourages $F_i$ such that for each pair of histories some $F_i^2$ lies inside both corresponding smaller entourages.

For each $n,i$ the open set $\bigcup_{d\in A}\big(F_i[d]\cap(d-1/(n+1),d+1/(n+1))\big)$ contains $A$. As $A$ is not $G_\delta$, an irrational $x$ belongs to all these sets. At round $n$ choose $i$ for the current and preceding histories, and reply with a witnessing $d$. The play is legal and $x$ is in all the balls, so the replies converge to a rational point by closedness of $A$. Yet they converge to $x$ in the coarser Euclidean topology, a contradiction. $\blacksquare$
