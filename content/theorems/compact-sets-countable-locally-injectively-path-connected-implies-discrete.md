---
name: Discreteness from local injective paths and countable compact sets
kind: implication
hypotheses: [compact-sets-countable, locally-injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.CompactSetsCountable.discrete
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
space with [only countable compact sets](../properties/compact-sets-countable.md)
is [discrete](../properties/discrete.md).

## Proof

Each point belongs to an injectively path connected open set $U$.
Every compact subset of $U$ is compact in the whole space and hence
countable. Thus $U$ [has at most one point](compact-sets-countable-injectively-path-connected-implies-subsingleton.md),
so the singleton of the original point is open. $\blacksquare$
