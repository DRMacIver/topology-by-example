---
name: 'Locally Euclidean spaces have half-space charts'
kind: implication
hypotheses: [locally-euclidean]
conclusion: locally-euclidean-half-space
status: lean
lean: TopologyByExample.LocalModels.half_variable_of_variable
---
## Statement

A [locally Euclidean](../properties/locally-euclidean.md) space is
[locally a Euclidean half-space](../properties/locally-euclidean-half-space.md).

## Proof

At each point, [convert the chart](locally-n-euclidean-implies-locally-n-euclidean-half-space.md)
to a half-space chart of the same dimension by exponentiating the last
coordinate in positive dimensions and keeping zero-dimensional charts
unchanged. $\blacksquare$
