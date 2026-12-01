---
name: Compact subsets are countable
status: lean
lean: TopologyByExample.HartModifiedCocountable.countable_of_isCompact
---
## Statement

Every compact subset of $X$ is countable.

## Proof

Its image under the [collapse map](collapse-map.md) is compact in a cocountable
space, hence finite. Each fibre of that map is countable, so the original
compact subset lies in a finite union of countable sets. $\blacksquare$
