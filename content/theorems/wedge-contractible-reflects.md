---
name: Closed-point wedges reflect contractibility
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.contractible, arg1.contractible]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.contractible, arg2.contractible]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_contractible_left
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_contractible_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_contractible_right (X := X)⟩"
---
## Statement

If the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ of two spaces with [closed points](../properties/has-closed-point.md) is [contractible](../properties/contractible.md), then both $X$ and $Y$ are contractible.

## Proof

Both $X$ and $Y$ are retracts of $X \vee Y$, and contractibility is inherited by retracts. $\blacksquare$
