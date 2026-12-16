---
name: 'Spaces locally modelled on the half-line are locally path connected'
kind: implication
hypotheses: [locally-half-line]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.LocalModels.half_path
---
## Statement

Spaces locally modelled on the half-line are locally path connected.

## Proof

Every point of the half-line has a base of intervals, each path connected by straight
segments. Apply [local path connectedness in charts](locally-path-connected-charts.md). $\blacksquare$
