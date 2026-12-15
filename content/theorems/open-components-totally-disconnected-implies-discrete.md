---
name: 'Totally disconnected spaces with open components are discrete'
kind: implication
hypotheses: [open-components, totally-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_2
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_2 _ _ h1 inferInstance)"
---
## Statement

Totally disconnected spaces with open components are discrete.

## Proof

Every component is a singleton, so the hypothesis makes every singleton open. $\blacksquare$
