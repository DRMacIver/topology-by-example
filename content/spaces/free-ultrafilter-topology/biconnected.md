---
value: true
status: lean
lean: TopologyByExample.UltrafilterTopology.biconnectedSpace
---
The space is [hyperconnected](hyperconnected.md), so no two nonempty open sets are disjoint and $X$ is connected. Suppose $X = A \cup B$ is a partition of $X$ into two disjoint subsets. Since $F$ is closed under intersections and does not contain $\emptyset$, at least one of $A$ and $B$, say $A$, does not belong to $F$. Its complement $X \setminus A$ then belongs to $F$. For every $a \in A$, the superset $(X \setminus A) \cup \{a\}$ also belongs to $F$, hence is open in $X$, and its intersection with $A$ is $\{a\}$. Thus $A$ is discrete in the subspace topology, so if $A$ is connected it has at most one point. Therefore $X$ cannot be partitioned into two connected subsets each containing at least two points, so $X$ is [biconnected](../../properties/biconnected.md). $\blacksquare$
