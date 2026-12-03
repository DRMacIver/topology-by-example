---
name: Finite complements of open sets obstruct biconnectedness
kind: general
concerns: {properties: [biconnected, finite]}
status: lean
lean: TopologyByExample.not_biconnected_of_finite_complements
---
## Statement

Suppose $X$ is infinite and every nonempty open set has finite complement. Then
$X$ is not [biconnected](../properties/biconnected.md).

## Proof

Because $X$ is infinite, there is a bijection between $X$ and two disjoint
copies of $X$, which partitions $X$ into two disjoint infinite subsets $A$ and
$B$. For either part $A$, if $U$ and $V$ are open subsets of $X$ both meeting
$A$, then $U$ and $V$ are nonempty, so $X \setminus U$ and $X \setminus V$ are
finite; hence $X \setminus (U \cap V) = (X \setminus U) \cup (X \setminus V)$
is finite, and the infinite set $A$ must meet $U \cap V$. Therefore $A$ cannot
be written as the union of two disjoint nonempty relatively open sets, so $A$ is
connected. The same holds for $B$. Since both $A$ and $B$ are infinite, each
has at least two points, so this partition rules out biconnectedness.
$\blacksquare$
