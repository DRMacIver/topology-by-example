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

Partition $X$ into two sets of the same cardinality as $X$, using a bijection
between $X$ and two disjoint copies of $X$. Each part $A$ is infinite. If two
open sets meet $A$, the complement of their intersection is finite, so their
intersection still meets $A$. Thus each part is connected and contains at least
two points. This partition rules out biconnectedness. $\blacksquare$
