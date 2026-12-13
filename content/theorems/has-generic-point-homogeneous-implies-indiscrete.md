---
name: Every homogeneous space with a generic point is indiscrete
kind: implication
hypotheses: [has-generic-point, homogeneous]
conclusion: indiscrete
cross_ids:
  pi-base: [T000596]
status: lean
lean: TopologyByExample.HasGenericPoint.indiscrete_of_homogeneous
---
## Statement

Every homogeneous space with a generic point is indiscrete.

## Proof

Any homeomorphism maps a generic point to a generic point, so by homogeneity
every point is generic. Hence every nonempty open set contains all points. $\blacksquare$
