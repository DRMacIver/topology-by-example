---
name: A Sierpiński join reflects local relative compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.locally-relatively-compact
  - arg1.locally-relatively-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.locallyRelativelyCompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.locallyRelativelyCompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [locally relatively compact](../properties/locally-relatively-compact.md), then $X$ is locally relatively compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and local relative compactness is closed hereditary. $\blacksquare$
