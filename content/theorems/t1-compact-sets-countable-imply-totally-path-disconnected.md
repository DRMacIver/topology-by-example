---
name: '$T_1$ spaces with only countable compact subsets are totally path disconnected'
kind: implication
hypotheses: [t1, compact-sets-countable]
conclusion: totally-path-disconnected
status: lean
lean: TopologyByExample.CompactSetsCountable.totallyPathDisconnected
---
## Statement

Every [$T_1$ space](../properties/t1.md) with
[only countable compact subsets](../properties/compact-sets-countable.md)
is [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The image of a path is compact and hence countable. Regard the path as
a map into its image, a countable $T_1$ space. Its
[endpoints coincide](countable-t1-paths-constant.md). $\blacksquare$
