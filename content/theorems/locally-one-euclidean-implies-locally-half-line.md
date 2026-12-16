---
name: 'Real charts give half-line charts'
kind: implication
hypotheses: [locally-one-euclidean]
conclusion: locally-half-line
status: lean
lean: TopologyByExample.LocalModels.charts_ray
cross_ids:
  pi-base: [T000887]
---
## Statement

Every locally $1$-Euclidean space is locally modelled on $[0,\infty)$.

## Proof

Composing each chart with the exponential gives a chart into the open subspace $(0,\infty)$ of the half-line.
$\blacksquare$
