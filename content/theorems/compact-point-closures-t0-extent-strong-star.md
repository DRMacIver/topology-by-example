---
name: 'Countable extent and compact point closures imply strong star-Lindelöfness in $T_0$ spaces'
kind: implication
hypotheses: [compact-point-closures, t0, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_compact_closures
---
## Statement

A [$T_0$](../properties/t0.md) space of [countable extent](../properties/countable-extent.md)
with [compact point closures](../properties/compact-point-closures.md)
is [strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Every singleton closure
[contains a closed point](compact-point-closures-closed-specialisations.md).
Apply the [countable extent criterion](countable-extent-closed-points-strong-star.md)
with empty exceptional set. $\blacksquare$
