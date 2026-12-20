---
name: Spaces of size $\aleph_1$ with unique sequential limits and $G_\delta$ points are well-filtered
kind: implication
hypotheses: [cardinality-aleph-one, unique-sequential-limits, gdelta-points]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFiltered_of_alephOne_gdelta
---
## Statement

Every space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
and [$G_\delta$ points](../properties/gdelta-points.md) is
[well-filtered](../properties/well-filtered.md).

## Proof

At this cardinality [every compact subset is sequentially compact](sequential-compact-subsets-aleph-one.md).
The [criterion for spaces with $G_\delta$ points](sequential-compact-subsets-us-gdelta-well-filtered.md)
now applies. $\blacksquare$
