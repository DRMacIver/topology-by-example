---
name: Compact intersections in spaces of size $\aleph_1$ with $G_\delta$ points
kind: implication
hypotheses: [cardinality-aleph-one, gdelta-points, unique-sequential-limits]
conclusion: coherent
status: lean
lean: TopologyByExample.CompactRemainders.coherent
---
## Statement

Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with [$G_\delta$ points](../properties/gdelta-points.md) and
[unique sequential limits](../properties/unique-sequential-limits.md)
is [coherent](../properties/coherent.md).

## Proof

Let $A$ and $B$ be compact subsets. Each is
[sequentially compact by the cardinality bound](sequential-compact-subsets-aleph-one.md).
Their [intersection is sequentially compact](sequentially-compact-intersection-unique-limits.md)
by uniqueness of sequential limits, so it is countably compact.
Since $A$ is Lindelöf, the
[countable compactness criterion](aleph-one-countably-compact-subsets.md)
applied to $A\cap B\subseteq A$ shows that $A\cap B$ is compact.
This works in particular for compact saturated sets. $\blacksquare$
