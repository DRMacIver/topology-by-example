---
name: "Charts in Euclidean half-spaces give local second countability"
kind: implication
hypotheses: [locally-euclidean-half-space]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocalModels.Variable.locallySecondCountable
lean_proof: "TopologyByExample.LocalModels.Variable.locallySecondCountable h1"
---
## Statement

A space admitting local [charts in Euclidean half-spaces](../properties/locally-euclidean-half-space.md) is
[locally second countable](../properties/locally-second-countable.md). The dimension may vary with the point.

## Proof

Every Euclidean half-space is second countable as a subspace of a
Euclidean space. Restrict a countable base to the image of a chart and
pull it back. The resulting family is a countable base on the chart domain. $\blacksquare$
