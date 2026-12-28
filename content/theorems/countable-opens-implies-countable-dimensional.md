---
name: "Indiscrete pieces of a countable topology"
kind: implication
hypotheses: [countably-many-open-sets]
conclusion: countable-dimensional
status: lean
lean: TopologyByExample.CountablyManyOpenSets.countableDimensional
---
## Statement

Every space with [countably many open sets](../properties/countably-many-open-sets.md)
is [countable-dimensional](../properties/countable-dimensional.md).

## Proof

Partition the space into classes of points having exactly the same
open neighbourhoods. Distinct classes have distinct closures of their
representative singletons. There are only countably many closed sets,
so there are at most countably many classes.

Each class carries the indiscrete topology, for which the whole
class is a clopen base element. Hence the classes form a countable
cover by zero-dimensional subspaces. $\blacksquare$
