---
name: A closed-point wedge passes commutativity of fundamental groups to its summands
kind: transfer
lean_universe: shared
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.abelian-fundamental-group, arg1.abelian-fundamental-group]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.abelian-fundamental-group, arg2.abelian-fundamental-group]
status: lean
lean: TopologyByExample.SatX2.Wedge.abelian_left_of_wedge
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.abelian_left_of_wedge (X := X) (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.SatX2.Wedge.abelian_right_of_wedge (X := X) (Y := Y)⟩"
---
## Statement

Let $X$ and $Y$ have [closed points](../properties/has-closed-point.md).
If their [closed-point wedge](../operators/wedge.md) has
[abelian fundamental groups](../properties/abelian-fundamental-group.md)
at all points, then so do both summands.

## Proof

Collapsing the other summand to the glued point gives a continuous left
inverse to each inclusion. Applying the fundamental group functor with
basepoint anywhere in the chosen summand gives a left inverse on groups.
Its fundamental group thus embeds in an abelian group. $\blacksquare$
