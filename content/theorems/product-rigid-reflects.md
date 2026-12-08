---
name: A nonempty product is rigid only if both factors are rigid
kind: transfer
operator: product
clauses:
- - ~result.rigid
  - arg1.rigid
- - ~result.rigid
  - arg2.rigid
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_rigid_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_rigid_of_right hY h⟩
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [rigid](../properties/rigid.md), then both $X$ and $Y$ are rigid.

## Proof

Any nontrivial autohomeomorphism of either factor acts on that coordinate to give a nontrivial autohomeomorphism of $X \times Y$. $\blacksquare$
