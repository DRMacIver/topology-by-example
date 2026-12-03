---
name: Closed-point wedges and functionally Hausdorff
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.functionally-hausdorff, ~arg2.functionally-hausdorff, result.functionally-hausdorff]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.functionally-hausdorff, arg2.functionally-hausdorff]
status: lean
lean: TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.functionallyHausdorffSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if both $X$ and $Y$ are functionally Hausdorff.

## Proof

Both inclusions are continuous injections, while conversely any two distinct points of $X \vee Y$ have distinct images under at least one of the two continuous retractions onto $X$ and $Y$, so composing a separating continuous real function with that retraction separates them.
