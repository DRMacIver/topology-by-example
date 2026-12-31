---
name: A Sierpiński join reflects normality to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.normal
  - arg1.normal
status: lean
lean: TopologyByExample.SierpinskiJoin.normalSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.normalSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [normal](../properties/normal.md), then $X$ is normal.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and normality is closed hereditary. $\blacksquare$
