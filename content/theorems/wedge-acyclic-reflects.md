---
name: A closed-point wedge reflects acyclicity to its summands
kind: transfer
lean_universe: shared
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.acyclic, arg1.acyclic]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.acyclic, arg2.acyclic]
status: lean
lean: TopologyByExample.SatX2.Wedge.acyclic_left_of_wedge
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_left_of_wedge h, fun hX hY h ↦ by let := hX; let := hY; exact TopologyByExample.SatX2.Wedge.acyclic_right_of_wedge h⟩"
---
## Statement

If the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ of two spaces with [closed points](../properties/has-closed-point.md) is [acyclic](../properties/acyclic.md), then so are $X$ and $Y$.

## Proof

Each summand is a retract of the wedge: it includes into the wedge, and collapsing the other summand to the glued point retracts the wedge onto it. On singular homology with integer coefficients the inclusion followed by the retraction is the identity, so in each degree the homology of a summand is a direct summand of the homology of the wedge. Vanishing in positive degrees therefore passes to the summand. Path connectedness passes to a retract as well, as the retraction is a continuous surjection. $\blacksquare$
