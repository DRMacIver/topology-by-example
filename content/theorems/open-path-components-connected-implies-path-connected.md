---
name: 'Connected spaces with open path components are path connected'
kind: implication
hypotheses: [open-path-components, connected]
conclusion: path-connected
status: lean
lean: TopologyByExample.ForbiddenTriples.a2_3
lean_proof: "Classical.byContradiction (@TopologyByExample.ForbiddenTriples.a2_3 _ _ h1 inferInstance)"
---
## Statement

Connected spaces with open path components are path connected.

## Proof

Each path component is also closed, since its complement is the union of the other path components.
In a connected space the component of any point is therefore the whole space. This proves that any
two points are joined by a path. $\blacksquare$
