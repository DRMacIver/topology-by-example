---
name: Closed-point wedges and the fixed-point property
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.fixed-point-property, ~arg2.fixed-point-property, result.fixed-point-property]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.fixed-point-property, arg1.fixed-point-property]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.fixed-point-property, arg2.fixed-point-property]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.PolishSpaces.wedge_fixedPointProperty_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each [have a closed point](../properties/has-closed-point.md), the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ has the [fixed-point property](../properties/fixed-point-property.md) if and only if both $X$ and $Y$ do.

## Proof

Each summand is a retract of $X \vee Y$, so the fixed-point property passes to both summands; conversely, retracting the opposite summand to the glued point reduces any self-map of $X \vee Y$ to a self-map of the summand containing the image of the glued point. $\blacksquare$
