---
name: Closed-point wedges preserve closed discrete subsets of cardinality $\mathfrak{c}$
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.closed-discrete-continuum, result.closed-discrete-continuum]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg2.closed-discrete-continuum, result.closed-discrete-continuum]
status: lean
lean: TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_left
lean_proof: "⟨fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_left h), fun h1 h2 h ↦ (let _ := h1; let _ := h2; TopologyByExample.GapTransfers.closedDiscreteContinuum_wedge_right h)⟩"
---
## Statement

If both $X$ and $Y$ [have a closed point](../properties/has-closed-point.md) and at least one of them [contains a closed discrete subset of cardinality $\mathfrak{c}$](../properties/closed-discrete-continuum.md), then so does their [closed-point wedge](../operators/wedge.md).

## Proof

When both summands have closed points, each embeds as a closed subspace of the wedge. $\blacksquare$
