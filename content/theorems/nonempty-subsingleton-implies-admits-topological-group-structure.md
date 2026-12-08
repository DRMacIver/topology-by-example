---
name: Every one-point space admits a topological group structure
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: admits-topological-group-structure
status: lean
lean: TopologyByExample.PolishSpaces.nonempty_subsingleton_admitsTopologicalGroupStructure
---
## Statement

Every nonempty space with [at most one point](../properties/subsingleton.md)
[admits a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

A one-point set carries a unique group structure, whose multiplication and inversion maps are
constant and therefore continuous. $\blacksquare$
