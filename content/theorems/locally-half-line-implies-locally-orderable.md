---
name: 'Spaces locally modelled on the half-line are locally orderable'
kind: implication
hypotheses: [locally-half-line]
conclusion: locally-orderable
status: lean
lean: TopologyByExample.LocalModels.half_order
---
## Statement

Spaces locally modelled on the half-line are locally orderable.

## Proof

Take the path component of the image point within the chart image. This is open in the
half-line since the half-line is locally path connected. It is an interval, so its
subspace topology agrees with the order topology. Pull its order back to the
corresponding neighbourhood in the space. $\blacksquare$
