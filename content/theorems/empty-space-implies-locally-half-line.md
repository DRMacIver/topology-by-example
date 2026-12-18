---
name: The empty space is locally half-line
kind: implication
hypotheses: [empty-space-property]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.LocalModels.charts_of_isEmpty
---
## Statement

Every [empty](../properties/empty-space-property.md) space is [locally homeomorphic to $[0, \infty)$](../properties/locally-half-line.md).

## Proof

The requirement that every point have an open neighbourhood homeomorphic to an open subset of $[0, \infty)$ holds vacuously when there are no points. $\blacksquare$
