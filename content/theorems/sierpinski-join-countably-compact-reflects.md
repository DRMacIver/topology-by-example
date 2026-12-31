---
name: A Sierpiński join reflects countable compactness to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.countably-compact
  - arg1.countably-compact
status: lean
lean: TopologyByExample.SierpinskiJoin.countablyCompactSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.countablyCompactSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [countably compact](../properties/countably-compact.md), then $X$ is countably compact.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and countable compactness is closed hereditary. $\blacksquare$
