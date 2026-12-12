---
name: T₁ $G_\delta$ spaces have $G_\delta$ points
kind: implication
hypotheses:
- gdelta-space
- t1
conclusion: gdelta-points
status: lean
lean: TopologyByExample.GDeltaSpace.points
cross_ids:
  pi-base:
  - T000502
---
## Statement

T₁ $G_\delta$ spaces have $G_\delta$ points.

## Proof

Every singleton is closed and hence $G_\delta$. $\blacksquare$
