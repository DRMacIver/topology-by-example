---
name: A Sierpiński join reflects the Lindelöf property to the upper summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.lindelof
  - arg1.lindelof
status: lean
lean: TopologyByExample.SierpinskiJoin.lindelofSpace_left
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.lindelofSpace_left (Y := Y)"
---
## Statement

If $X \triangleleft Y$ is [Lindelöf](../properties/lindelof.md), then $X$ is Lindelöf.

## Proof

$X$ is a closed subspace of $X \triangleleft Y$, and the Lindelöf property is closed hereditary. $\blacksquare$
