---
name: Realcompact spaces are Dieudonné complete
kind: implication
hypotheses: [realcompact]
conclusion: dieudonne-complete
status: lean
lean: TopologyByExample.dieudonneComplete_of_realcompact
---
## Statement

Realcompact spaces are Dieudonné complete.

## Proof

Embed the space as a closed subspace of a product of real lines. The
product uniformity is complete, since a Cauchy filter converges in each
coordinate and thus in the product. A closed subspace inherits completeness. $\blacksquare$
