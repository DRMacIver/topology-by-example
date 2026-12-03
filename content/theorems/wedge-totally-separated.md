---
name: Closed-point wedges and totally separated
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.totally-separated, ~arg2.totally-separated, result.totally-separated]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-separated, arg1.totally-separated]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.totally-separated, arg2.totally-separated]
status: lean
lean: TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.totallySeparatedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[totally separated](../properties/totally-separated.md) if and only if both $X$ and $Y$ are totally separated.

## Proof

Both inclusions are continuous injections. Conversely, a clopen set in one summand either avoids its basepoint (and maps to a clopen subset of $X \vee Y$) or contains its basepoint (and glues with the entire other summand to a clopen set in $X \vee Y$), separating every pair of distinct points.
