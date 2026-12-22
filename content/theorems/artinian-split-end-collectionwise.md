---
name: Adding a single closed point beside an upper summand
kind: general
concerns: {properties: [collectionwise-hausdorff, has-closed-point, subsingleton]}
status: lean
lean: TopologyByExample.ArtinianEnds.End.split_collectionwise
---
## Statement

Form the [ordinal sum](artinian-ordinal-sum-properties.md) $Z+(T\sqcup S)$
with $S$ a singleton, using the description by open sets for arbitrary
spaces. If $T$ has no [closed point](../properties/has-closed-point.md),
the sum is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md).

## Proof

Each point of $Z$ specialises to the point of $S$. A point of $T$
closed in the sum would also be closed in $T$. Thus only one point
can be closed. Every closed discrete subset consists of closed points,
so has at most one member. $\blacksquare$
