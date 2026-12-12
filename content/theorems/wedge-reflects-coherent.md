---
name: Coherence passes from a closed-point wedge to its summands
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.coherent, arg1.coherent]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.coherent, arg2.coherent]
status: lean
lean: TopologyByExample.ClosedPointWedge.reflectCoherent
lean_proof: >-
  ⟨fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).1,
   fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.reflectCoherent h).2⟩
---
## Statement

Suppose $X$ and $Y$ each have a [closed point](../properties/has-closed-point.md).
If their [closed-point wedge](../operators/wedge.md) is
[coherent](../properties/coherent.md), then both $X$ and $Y$ are coherent.

## Proof

Collapsing either summand to the point of attachment retracts the wedge
onto the other summand. Apply [coherence of retracts](coherent-retract.md).
$\blacksquare$
