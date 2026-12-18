---
name: 'Spaces locally modelled on the half-line are locally compact'
kind: implication
hypotheses: [locally-half-line]
conclusion: locally-compact
status: lean
lean: TopologyByExample.LocalModels.half_compact
---
## Statement

Spaces locally modelled on the half-line are locally compact.

## Proof

The half-line is a closed subspace of the locally compact real line. Apply [local
compactness in charts](locally-compact-charts.md). $\blacksquare$
