---
name: Subparacompact spaces of size $\aleph_1$ with unique sequential limits are well-filtered
kind: implication
hypotheses: [cardinality-aleph-one, unique-sequential-limits, subparacompact]
conclusion: well-filtered
status: lean
lean: TopologyByExample.wellFiltered_of_alephOne_subparacompact
---
## Statement

Every [subparacompact](../properties/subparacompact.md) space of
[cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
with [unique sequential limits](../properties/unique-sequential-limits.md)
is [well-filtered](../properties/well-filtered.md).

## Proof

At this cardinality [every compact subset is sequentially compact](sequential-compact-subsets-aleph-one.md).
Apply the [criterion for subparacompact spaces](sequential-compact-subsets-us-subparacompact-well-filtered.md).
$\blacksquare$
