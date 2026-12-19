---
name: Contracting a wedge using a pointed contraction
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.contractible, ~arg2.pointed-contractions, result.contractible]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.contractible, ~arg1.pointed-contractions, result.contractible]
status: lean
lean: TopologyByExample.ClosedPointWedge.contractible_of_pointed_right
lean_proof: >-
  ⟨fun a b c h ↦ by
    let := a
    let := b
    let := c
    exact TopologyByExample.ClosedPointWedge.contractible_of_pointed_right h,
  fun a b c h ↦ by
    let := a
    let := b
    let := c
    exact TopologyByExample.ClosedPointWedge.contractible_of_pointed_left h⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If one is [contractible](../properties/contractible.md) and the other admits
[pointed contractions at every point](../properties/pointed-contractions.md),
then their [wedge](../operators/wedge.md) is contractible.

## Proof

Contract the second summand to the gluing point, keeping that point
fixed. Extend by the identity on the first summand. The two maps to
the path space agree at the gluing point and hence descend to the
wedge. Evaluation is continuous since the time interval is locally
compact Hausdorff. The final map takes values in the first summand,
so following it with a contraction of that summand finishes the proof.
The same argument works with the summands exchanged. $\blacksquare$
