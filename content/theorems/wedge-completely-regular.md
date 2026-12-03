---
name: Closed-point wedges and completely regular
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.completely-regular, ~arg2.completely-regular, result.completely-regular]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-regular, arg1.completely-regular]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.completely-regular, arg2.completely-regular]
status: lean
lean: TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.completelyRegularSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[completely regular](../properties/completely-regular.md) if and only if both $X$ and $Y$ are completely regular.

## Proof

Both summands embed into $X \vee Y$. Conversely, continuous $[0, 1]$-valued separating functions on $X$ and $Y$ that agree at the basepoints paste continuously on $X \vee Y$, and a function vanishing at a non-basepoint while equal to $1$ at the basepoint extends by the constant $1$ over the other summand.
