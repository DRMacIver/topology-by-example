---
name: Countable stars from relatively compact neighbourhoods and countable extent
kind: implication
hypotheses: [t0, locally-relatively-compact, countable-extent]
conclusion: strongly-star-lindelof
status: lean
lean: TopologyByExample.StarCover.StronglyStarLindelof.of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[$T_0$](../properties/t0.md) space of
[countable extent](../properties/countable-extent.md) is
[strongly star-Lindelöf](../properties/strongly-star-lindelof.md).

## Proof

The closure of $\{x\}$ is a closed subset of the compact closure
of some neighbourhood of $x$, so is itself compact. As a nonempty
compact $T_0$ space it [has a closed point](compact-t0-nonempty-implies-has-closed-point.md).
This point is also closed in the whole space. Thus the
[closed point criterion for stars](countable-extent-closed-points-strong-star.md)
applies. $\blacksquare$
