---
name: 'Every nonempty D-space has a closed point'
kind: implication
hypotheses: [van-douwen-d-space, ~empty-space-property]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_3
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k12_3 _ _ h1 h2)"
---
## Statement

Every nonempty D-space has a closed point.

## Proof

Apply the [D-space property](../properties/van-douwen-d-space.md) to the constant assignment of the
entire space. Its closed discrete kernel is nonempty. Each point of the kernel is closed in it, and
thus closed in the space. $\blacksquare$
