---
name: Adding an isolated point to a nontrivial connected rigid space
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.rigid, ~arg2.rigid, ~arg2.subsingleton, arg1.subsingleton, result.rigid]
lean_proof: |
  fun _ _ _ _ ↦ by
    rcases subsingleton_or_nontrivial X with h | h
    · exact Or.inl h
    · exact Or.inr TopologyByExample.HomeoGroups.sum_rigid_of_nontrivial
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_of_nontrivial
---
## Statement

Let $X$ be [connected](../properties/connected.md) and
[rigid](../properties/rigid.md) with at least two points, and
let $Y$ have at most one point. Then $X\sqcup Y$ is rigid.

## Proof

The space $Y$ is rigid and strictly smaller than $X$, so the
[homeomorphism group of the sum](sum-smaller-rigid-summand.md)
is isomorphic to the trivial group of homeomorphisms of $X$.
