---
name: Decreasing intersections of compact connected sets
kind: general
status: lean
lean: TopologyByExample.CompactLimits.isConnected_iInter
concerns:
  properties: [compact, connected, normal]
---
## Statement

Let $K_0 \supseteq K_1 \supseteq \cdots$ be a decreasing sequence of nonempty compact closed [connected](../properties/connected.md) subsets of a [normal](../properties/normal.md) space $X$. Then $K = \bigcap_{n \in \mathbb{N}} K_n$ is nonempty and connected.

## Proof

Because $(K_n)_{n \in \mathbb{N}}$ is a decreasing sequence of nonempty closed subsets of the compact space $K_0$, the finite intersection property gives $K \ne \emptyset$.

To prove connectedness, suppose $K$ is covered by two disjoint closed subsets $A$ and $B$ of $X$. (Since $K$ is closed in $X$, any two disjoint relatively closed subsets of $K$ are closed in $X$.) Because $X$ is normal, there exist disjoint open sets $U \supseteq A$ and $V \supseteq B$. Then $K \subseteq U \cup V$, so $\bigcap_{n \in \mathbb{N}} (K_n \setminus (U \cup V)) = \emptyset$. The sets $K_n \setminus (U \cup V)$ form a decreasing sequence of closed subsets of the compact space $K_0$; by the finite intersection property, some $K_N \setminus (U \cup V)$ is empty, meaning $K_N \subseteq U \cup V$. Because $K_N$ is connected and $U$ and $V$ are disjoint open sets, either $K_N \subseteq U$ or $K_N \subseteq V$. In the first case $K \subseteq U$ misses $B$, so $K \subseteq A$; in the second case $K \subseteq V$ misses $A$, so $K \subseteq B$. Thus $K$ cannot be partitioned into two disjoint nonempty relatively closed sets, so $K$ is connected. $\blacksquare$
