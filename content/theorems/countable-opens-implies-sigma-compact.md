---
name: "A countable topology gives a countable compact cover"
kind: implication
hypotheses: [countably-many-open-sets]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CountablyManyOpenSets.sigmaCompact
---
## Statement

Every space with [countably many open sets](../properties/countably-many-open-sets.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Partition the space into classes of points having exactly the same
open neighbourhoods. Distinct classes have distinct closures of their
representative singletons. There are only countably many closed sets,
so there are at most countably many classes.

Every nonempty relatively open subset of a class is the whole
class, so any one member of a cover that meets the class covers it.
Each class is therefore compact. $\blacksquare$
