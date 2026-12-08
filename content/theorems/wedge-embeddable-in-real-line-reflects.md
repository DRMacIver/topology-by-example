---
name: Closed-point wedges reflect embeddability in the real line
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.embeddable-in-real-line, arg1.embeddable-in-real-line]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.embeddable-in-real-line, arg2.embeddable-in-real-line]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_left
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.PolishSpaces.wedge_embeddableInRealLine_right (X := X)⟩"
---
## Statement

If the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ of two spaces with [closed points](../properties/has-closed-point.md) is [embeddable in the real line](../properties/embeddable-in-real-line.md), then both $X$ and $Y$ are.

## Proof

Both summands embed topologically into $X \vee Y$. $\blacksquare$
