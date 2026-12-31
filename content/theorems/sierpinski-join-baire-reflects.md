---
name: A Sierpiński join reflects the Baire property to the lower summand
kind: transfer
operator: sierpinski-join
clauses:
- - ~result.baire
  - arg2.baire
status: lean
lean: TopologyByExample.SierpinskiJoin.baireSpace_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.baireSpace_right (X := X)"
---
## Statement

If $X \triangleleft Y$ is [Baire](../properties/baire.md), then $Y$ is Baire.

## Proof

$Y$ is an open subspace of $X \triangleleft Y$, and the Baire property passes to open subspaces. $\blacksquare$
