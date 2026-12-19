---
name: Nontrivial point stabilizers in one summand rule out rigidity of a wedge
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.nontrivial-point-stabilizers, ~result.rigid]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.nontrivial-point-stabilizers, ~result.rigid]
status: lean
lean: TopologyByExample.ClosedPointWedge.not_rigid_of_stabilizer_right
lean_proof: >-
  ⟨fun a b h ↦ by
    let := a
    let := b
    exact TopologyByExample.ClosedPointWedge.not_rigid_of_stabilizer_right h,
  fun a b h ↦ by
    let := a
    let := b
    exact TopologyByExample.ClosedPointWedge.not_rigid_of_stabilizer_left h⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If either has [nontrivial point stabilizers](../properties/nontrivial-point-stabilizers.md),
their [wedge](../operators/wedge.md) is not [rigid](../properties/rigid.md).

## Proof

Choose a nonidentity homeomorphism of that summand fixing its gluing
point. It and its inverse extend over the wedge by the identity on the
other summand, giving mutually inverse continuous maps. The extended
homeomorphism still moves a point. $\blacksquare$
