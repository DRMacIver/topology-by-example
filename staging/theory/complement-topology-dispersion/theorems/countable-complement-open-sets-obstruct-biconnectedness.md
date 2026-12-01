---
name: Countable complements of open sets obstruct biconnectedness on an uncountable space
kind: general
concerns: {properties: [biconnected, countable]}
status: lean
lean: TopologyByExample.not_biconnected_of_countable_complements
---
## Statement

Suppose $X$ is uncountable and every nonempty open set has countable complement.
Then $X$ is not [biconnected](../properties/biconnected.md).

## Proof

An infinite set is in bijection with two disjoint copies of itself. Use such a
bijection to partition $X$ into two uncountable sets. If two open sets meet a
part, their complements are countable, so the complement of their intersection
is countable. Their intersection must still meet that uncountable part. Thus both
parts are connected and each has at least two points. $\blacksquare$
