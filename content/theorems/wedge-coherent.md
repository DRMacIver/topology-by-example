---
name: The closed-point wedge of coherent spaces is coherent
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.coherent, ~arg2.coherent, result.coherent]
status: lean
lean: TopologyByExample.ClosedPointWedge.coherentSpace
lean_proof: >-
  fun hX hY hx hy ↦ by let := hX; let := hY; let := hx; let := hy;
  exact TopologyByExample.ClosedPointWedge.coherentSpace
---
## Statement

If $X$ and $Y$ are [coherent](../properties/coherent.md) and each
[has a closed point](../properties/has-closed-point.md), their
[closed-point wedge](../operators/wedge.md) is coherent.

## Proof

Let $K$ and $L$ be compact saturated subsets of the wedge. Their traces
on each summand are compact because the summand is closed, and saturated
because its specialisation order is the restricted order. By coherence
the trace of $K\cap L$ on each summand is compact. Their union $K\cap L$
is therefore compact. $\blacksquare$
