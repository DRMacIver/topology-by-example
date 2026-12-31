---
name: A Sierpiński join reflects compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.compact
  - arg1.compact
status: lean
lean: TopologyByExample.SierpinskiJoin.compactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.compactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [compact](../properties/compact.md), then $X$ is compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and compactness is closed hereditary. $\blacksquare$
