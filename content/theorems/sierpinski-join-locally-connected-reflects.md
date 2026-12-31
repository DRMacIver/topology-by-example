---
name: A Sierpiński join reflects local connectedness to the lower summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.locally-connected
  - arg2.locally-connected
status: lean
lean: TopologyByExample.SierpinskiJoin.locallyConnectedSpace_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.locallyConnectedSpace_right (X := X)"
---
## Statement

If $X \triangleleft Y$ is [locally connected](../properties/locally-connected.md), then $Y$ is locally connected.

## Proof

$Y$ is an open subspace of $X \triangleleft Y$, and local connectedness passes to open subspaces. $\blacksquare$
