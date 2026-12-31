---
name: Countable extent suffices for the strongly star-Lindelöf property under $T_{1/2}$
kind: implication
hypotheses: [t-half, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_tHalf
---
## Statement

Every [$T_{1/2}$ space](../properties/t-half.md) of
[countable extent](../properties/countable-extent.md) is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

Each singleton closure
[contains a closed point](t-half-closed-specialisations.md).
Apply the [closed point criterion for stars](countable-extent-closed-points-strong-star.md)
with empty exceptional set. $\blacksquare$
