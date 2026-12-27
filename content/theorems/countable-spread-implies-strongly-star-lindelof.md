---
name: 'Countable spread gives strong star-Lindelöfness'
kind: implication
hypotheses: [countable-spread]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_countableSpread
---
## Statement

Every space of [countable spread](../properties/countable-spread.md)
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

For each open cover choose [a set with full star](separated-star-selection.md)
meeting each cover member in at most one point. The cover isolates
the points of this set in its subspace topology, so countable spread
makes it countable. $\blacksquare$
