---
name: Closed-point wedges reflect cardinality at most $2^{\mathfrak{c}}$
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.cardinality-at-most-2-to-c, arg1.cardinality-at-most-2-to-c]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.cardinality-at-most-2-to-c, arg2.cardinality-at-most-2-to-c]
status: lean
lean: TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_of_wedge
lean_proof: "⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_of_wedge h).1), fun h1 h2 h ↦ (let _ := h1; let _ := h2; (TopologyByExample.GapTransfers.cardinalityAtMostTwoToContinuum_of_wedge h).2)⟩"
---
## Statement

If both $X$ and $Y$ [have a closed point](../properties/has-closed-point.md) and their [closed-point wedge](../operators/wedge.md) has [cardinality at most $2^{\mathfrak{c}}$](../properties/cardinality-at-most-2-to-c.md), then both $X$ and $Y$ do.

## Proof

When both summands have closed points, each injects into the wedge. $\blacksquare$
