---
name: Every one-point space is contractible
kind: implication
hypotheses: [subsingleton]
conditions: [nonempty]
conclusion: contractible
status: lean
lean: TopologyByExample.PolishSpaces.nonempty_subsingleton_contractible
---
## Statement

Every nonempty space with [at most one point](../properties/subsingleton.md) is
[contractible](../properties/contractible.md).

## Proof

A nonempty space with at most one point is homeomorphic to a one-point space, and its identity map
is already constant, hence homotopic to a constant map. $\blacksquare$
