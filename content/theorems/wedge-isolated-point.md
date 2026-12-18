---
name: Isolated points in closed-point wedges
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg1.nondegenerate, ~arg1.has-isolated-point, result.has-isolated-point]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.connected, ~arg2.nondegenerate, ~arg2.has-isolated-point, result.has-isolated-point]
status: lean
lean: TopologyByExample.ClosedPointWedge.isolated_left
lean_proof: >-
  ⟨fun hX hY h k l ↦ by let := hX; let := hY; let := h; let := k; let := l;
  exact TopologyByExample.ClosedPointWedge.isolated_left,
  fun hX hY h k l ↦ by let := hX; let := hY; let := h; let := k; let := l;
  exact TopologyByExample.ClosedPointWedge.isolated_right⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
If either summand is connected, contains at least two points and
[has an isolated point](../properties/has-isolated-point.md), then the
[closed-point wedge sum](../operators/wedge.md) has an isolated point.

## Proof

In such a summand an isolated point cannot be the closed basepoint,
since its singleton would then be a nonempty proper clopen set.
Its singleton remains open in the wedge, as its preimage in the other
summand is empty. $\blacksquare$
