---
name: Stone spaces are spectral
kind: implication
hypotheses:
- stone-space
conclusion: spectral
status: lean
lean: TopologyByExample.Spectral.of_stone
cross_ids:
  pi-base:
  - T000531
---
## Statement

Stone spaces are spectral.

## Proof

A compact Hausdorff totally disconnected space is zero-dimensional. Its clopen sets are exactly its compact open sets, so they form a basis closed under finite intersections. The space is also sober since it is Hausdorff. $\blacksquare$
