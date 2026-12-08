---
name: Closed-point wedges of nowhere locally compact spaces
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.nowhere-locally-compact, ~arg2.nowhere-locally-compact, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.PolishSpaces.wedge_nowhereLocallyCompact
lean_proof: "fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.PolishSpaces.wedge_nowhereLocallyCompact"
---
## Statement

The [closed-point wedge sum](../operators/wedge.md) of two [nowhere locally compact](../properties/nowhere-locally-compact.md) spaces with [closed points](../properties/has-closed-point.md) is nowhere locally compact.

## Proof

Every nonempty open subset of $X \vee Y$ meets one of the open summand complements, so no compact subset can have nonempty interior. $\blacksquare$
