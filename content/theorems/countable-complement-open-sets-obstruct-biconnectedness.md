---
name: Countable complements of open sets obstruct biconnectedness on an uncountable space
kind: general
concerns: {properties: [biconnected, countable]}
status: lean
lean: TopologyByExample.not_biconnected_of_countable_complements
---
## Statement

Suppose $X$ is uncountable and every nonempty open subset of $X$ has countable complement. Then $X$ is not [biconnected](../properties/biconnected.md).

## Proof

Because $X$ is uncountable, it can be partitioned into two disjoint uncountable subsets $A$ and $B$ (for instance, using a bijection between $X$ and $X \times \{0, 1\}$). We claim that $A$ is connected. Suppose $U, V \subseteq X$ are open sets both meeting $A$. Then $U$ and $V$ are nonempty open sets in $X$, so $X \setminus U$ and $X \setminus V$ are countable by hypothesis, and hence $X \setminus (U \cap V) = (X \setminus U) \cup (X \setminus V)$ is countable. Since $A$ is uncountable, $A \cap U \cap V$ must be nonempty. In particular, $A$ is not the union of two disjoint nonempty sets open in $A$, so $A$ is connected.

By the same argument, $B$ is also connected. Since $A$ and $B$ are disjoint connected subsets of $X$, each having at least two points (indeed, uncountably many), $X$ is not biconnected by the [disjoint-subset criterion for biconnectedness](disjoint-connected-subsets-of-biconnected.md). $\blacksquare$
