---
name: "Charts in Euclidean spaces give local second countability"
kind: implication
hypotheses: [locally-euclidean]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.LocalModels.Variable.locallySecondCountable
lean_proof: "TopologyByExample.LocalModels.Variable.locallySecondCountable h1"
---
## Statement

A space admitting local [charts in Euclidean spaces](../properties/locally-euclidean.md) is
[locally second countable](../properties/locally-second-countable.md). The dimension may vary with the point.

## Proof

Euclidean spaces have countable bases of balls with rational centres
and radii. Restrict a countable base to the image of a chart and
pull it back. The resulting family is a countable base on the chart domain. $\blacksquare$
