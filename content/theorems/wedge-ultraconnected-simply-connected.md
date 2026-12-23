---
name: A closed-point wedge with an ultraconnected right summand is simply connected iff the left summand is
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~arg1.simply-connected, result.simply-connected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.ultraconnected, ~result.simply-connected, arg1.simply-connected]
exchange: true
status: lean
lean: TopologyByExample.SatX2.Wedge.simplyConnected_wedge_of_ultraconnected
lean_proof: "⟨fun hX hY hU hS ↦ by let := hX; let := hY; let := hU; let := hS; exact TopologyByExample.SatX2.Wedge.simplyConnected_wedge_of_ultraconnected, fun hX hY hU h ↦ by let := hX; let := hY; let := hU; let := h; exact TopologyByExample.SatX2.Wedge.simplyConnected_left_of_wedge (X := X) (Y := Y)⟩"
---
## Statement

Let $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md) and let $Y$ be [ultraconnected](../properties/ultraconnected.md). Then the [closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is [simply connected](../properties/simply-connected.md) if and only if $X$ is.

The same holds with the two summands exchanged.

## Proof

As in the [contractible case](wedge-ultraconnected-contractible.md), $X \vee Y$ is homotopy equivalent to $X$ when $Y$ is ultraconnected. Simple connectedness is invariant under homotopy equivalence.

Exchanging the two summands changes the wedge sum only by a homeomorphism, which gives
the same for the other order. $\blacksquare$
