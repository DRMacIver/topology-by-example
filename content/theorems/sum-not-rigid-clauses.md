---
name: A disjoint sum is rigid only if both summands are rigid
kind: transfer
operator: sum
clauses:
- - ~result.rigid
  - arg1.rigid
- - ~result.rigid
  - arg2.rigid
status: lean
lean: TopologyByExample.PolishSpaces.sum_not_rigid_of_left
lean_proof: ⟨fun h ↦ by_contra fun hX ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_left hX h, fun h ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.sum_not_rigid_of_right hY h⟩
---
## Statement

If the [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [rigid](../properties/rigid.md), then both $X$ and $Y$ are rigid.

## Proof

Any nontrivial autohomeomorphism of either summand extends by the identity on the other summand to a nontrivial autohomeomorphism of $X \sqcup Y$. $\blacksquare$
