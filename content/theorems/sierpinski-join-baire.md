---
name: A Sierpiński join is Baire when the lower summand is nonempty Baire
kind: transfer
operator: sierpinski-join
conditions:
- arg2.nonempty
clauses:
- - ~arg2.baire
  - result.baire
status: lean
lean: TopologyByExample.SierpinskiJoin.baireSpace_of_right
lean_proof: "fun h ↦ by let _ := h; exact TopologyByExample.SierpinskiJoin.baireSpace_of_right"
---
## Statement

If $Y$ is nonempty and [Baire](../properties/baire.md), then $X \triangleleft Y$ is Baire.

## Proof

Since $Y$ is open and dense in $X \triangleleft Y$, the traces on $Y$ of countably many dense open sets of $X \triangleleft Y$ are dense open sets in $Y$. Their intersection in $Y$ is nonempty and dense in $Y$, hence meets every nonempty open subset of $X \triangleleft Y$. $\blacksquare$
