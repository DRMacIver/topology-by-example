---
name: 'Discrete spaces are D-spaces'
kind: implication
hypotheses: [discrete]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_4
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.k12_4 _ _ inferInstance)"
---
## Statement

Discrete spaces are D-spaces.

## Proof

The whole space is closed and discrete, and the assigned neighbourhoods of all its points cover it. $\blacksquare$
