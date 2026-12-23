---
name: Adding a countable rigid summand to an uncountable connected rigid space
kind: transfer
operator: sum
clauses:
  - [~arg1.connected, ~arg1.rigid, ~arg2.rigid, ~arg2.countable, arg1.countable, result.rigid]
lean_proof: |
  fun _ _ _ _ ↦ by
    by_cases h : Countable X
    · exact Or.inl h
    · have : Uncountable X := not_countable_iff.mp h
      exact Or.inr TopologyByExample.HomeoGroups.sum_rigid_of_uncountable
exchange: true
status: lean
lean: TopologyByExample.HomeoGroups.sum_rigid_of_uncountable
---
## Statement

If $X$ is uncountable, [connected](../properties/connected.md)
and [rigid](../properties/rigid.md) and $Y$ is
[countable](../properties/countable.md) and rigid, then
$X\sqcup Y$ is rigid.

The same holds with the two summands exchanged.

## Proof

Since $|Y|<|X|$, the [homeomorphism group of the sum](sum-smaller-rigid-summand.md)
is isomorphic to that of $X$, which is trivial.

Exchanging the two summands changes the sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
