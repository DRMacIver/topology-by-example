---
name: Partition spaces have compact-open topological homeomorphism groups
kind: implication
hypotheses: [partition-topology]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.PartitionTopologySpace.compactOpen
---
## Statement

[Partition spaces](../properties/partition-topology.md) have
[compact-open topological homeomorphism groups](../properties/compact-open-homeo-group.md).

## Proof

These spaces are [Alexandrov](partition-topology-implies-alexandrov.md).
Suppose a homeomorphism sends $x$ to a point $y$ in the least open
neighbourhood of $x$. Any open set containing $y$ but missing $x$
would have an open complement containing $x$ and missing $y$.
Thus every open set containing $y$ contains $x$.
This verifies the [criterion for Alexandrov spaces](alexandrov-comparable-orbits.md). $\blacksquare$
