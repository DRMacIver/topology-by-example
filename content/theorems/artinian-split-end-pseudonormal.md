---
name: A countable upper summand prevents pseudonormality
kind: general
concerns: {properties: [countable, pseudonormal]}
status: lean
lean: TopologyByExample.ArtinianEnds.End.split_not_pseudo
---
## Statement

Form the [ordinal sum](artinian-ordinal-sum-properties.md) $Z+(T\sqcup S)$
with $T$ and $S$ nonempty, using the description by open sets for
arbitrary spaces. If $Z$ is nonempty and $S$ is countable, the sum fails
to be [pseudonormal](../properties/pseudonormal.md).

## Proof

The copies of $S$ and $T$ are disjoint closed sets and the former
is countable. Every open neighbourhood of either contains all of
$Z$, so they have no disjoint open neighbourhoods. $\blacksquare$
