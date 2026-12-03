---
name: Biconnectedness in hereditarily connected spaces
kind: general
concerns: {properties: [hereditarily-connected, biconnected, finite]}
status: lean
lean: TopologyByExample.biconnectedSpace_iff_finite_card_le_three
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) space $X$ is [biconnected](../properties/biconnected.md) if and only if it has at most three points.

## Proof

*If $X$ has at most three points.* Since $X$ is hereditarily connected, $X$ itself is connected. No partition of a set of at most three points can place at least two points in each part, so $X$ is biconnected.

*If $X$ is biconnected.* Suppose for contradiction that $X$ contains four distinct points $a, b, c, d$. Partition $X$ into $\{a, b\}$ and $X \setminus \{a, b\}$. Both subsets are connected by hereditary connectedness, and each contains at least two points (since $c, d \in X \setminus \{a, b\}$), contradicting biconnectedness of $X$. $\blacksquare$
