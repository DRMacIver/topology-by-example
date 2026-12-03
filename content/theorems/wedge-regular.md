---
name: Closed-point wedges and regular
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.regular, ~arg2.regular, result.regular]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.regular, arg1.regular]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.regular, arg2.regular]
status: lean
lean: TopologyByExample.ClosedPointWedge.regularSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.regularSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.regularSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[regular](../properties/regular.md) if and only if both $X$ and $Y$ are regular.

## Proof

Both summands embed into $X \vee Y$. Conversely, an open neighbourhood of the glued point contains closed neighbourhoods of the two basepoints whose union is a closed neighbourhood in $X \vee Y$, while points away from the glued point have closed neighbourhoods contained inside the open complement of the glued point in their summand.
