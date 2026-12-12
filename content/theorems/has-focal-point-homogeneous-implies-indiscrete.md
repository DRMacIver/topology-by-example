---
name: Every homogeneous space with a focal point is indiscrete
kind: implication
hypotheses: [has-focal-point, homogeneous]
conclusion: indiscrete
status: lean
lean: TopologyByExample.HasFocalPoint.indiscrete_of_homogeneous
---
## Statement

Every homogeneous space with a focal point is indiscrete.

## Proof

Any homeomorphism maps a focal point to a focal point, so by homogeneity
every point is focal. Hence every nonempty closed set contains all points. $\blacksquare$
