---
name: 'Totally path disconnected spaces with open path components are discrete'
kind: implication
hypotheses: [open-path-components, totally-path-disconnected]
conclusion: discrete
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_1
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_1 _ _ h1 inferInstance)"
---
## Statement

Totally path disconnected spaces with open path components are discrete.

## Proof

The path component of each point is its singleton, which is open by hypothesis. $\blacksquare$
