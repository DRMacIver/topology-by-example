---
name: 'Spaces locally modelled on the half-line have no isolated points'
kind: implication
hypotheses: [locally-half-line]
conclusion: ~has-isolated-point
status: lean
lean: TopologyByExample.LocalModels.half_no_isolated
---
## Statement

Spaces locally modelled on the half-line have no isolated points.

## Proof

An open singleton would map under a chart to an open singleton in $[0,\infty)$. Every
neighbourhood of a point in the half-line contains larger points. $\blacksquare$
