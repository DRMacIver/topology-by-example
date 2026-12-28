---
name: Strong star-Lindelöfness from countable extent
kind: implication
hypotheses: [t1, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_countableExtent
---
## Statement

Every [T₁](../properties/t1.md) space of
[countable extent](../properties/countable-extent.md)
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

For each open cover, the
[closed discrete selection theorem](countable-extent-closed-discrete-star-selection.md)
gives a countable closed discrete set whose star covers the space.
Its points are the required selection. $\blacksquare$
