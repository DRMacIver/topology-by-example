---
name: A Sierpiński join reflects local path connectedness to the lower summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.locally-path-connected
  - arg2.locally-path-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.locallyPathConnectedSpace_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.locallyPathConnectedSpace_right (X := X)"
---
## Statement

If $X \triangleleft Y$ is [locally path connected](../properties/locally-path-connected.md), then $Y$ is locally path connected.

## Proof

$Y$ is an open subspace of $X \triangleleft Y$, and local path connectedness passes to open subspaces. $\blacksquare$
