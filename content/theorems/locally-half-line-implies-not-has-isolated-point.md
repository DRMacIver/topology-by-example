---
name: 'Half-line charts exclude isolated points'
kind: implication
hypotheses: [locally-half-line]
conclusion: ~has-isolated-point
status: lean
lean: TopologyByExample.LocalModels.charts_no_isolated
cross_ids:
  pi-base: [T000762]
---
## Statement

A space locally modelled on $[0,\infty)$ has no isolated points.

## Proof

The image of an open singleton under a chart would be open in the half-line.
It would also be closed, contradicting connectedness of the half-line.
$\blacksquare$
