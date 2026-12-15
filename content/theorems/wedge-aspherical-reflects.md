---
name: A closed-point wedge reflects asphericity to its summands
kind: transfer
lean_universe: shared
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.aspherical, arg1.aspherical]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.aspherical, arg2.aspherical]
status: lean
lean: TopologyByExample.SatX2.Wedge.aspherical_left_of_wedge
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_left_of_wedge (X := X) (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.aspherical_right_of_wedge (X := X) (Y := Y)⟩"
---
## Statement

If the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ of two spaces with [closed points](../properties/has-closed-point.md) is [aspherical](../properties/aspherical.md), then so are $X$ and $Y$.

## Proof

Each summand is a retract of the wedge, by including it and collapsing the other summand to the glued point. A retract of an aspherical space is aspherical: the higher homotopy groups of the summand, at any point, embed as direct factors of those of the wedge, which vanish. $\blacksquare$
