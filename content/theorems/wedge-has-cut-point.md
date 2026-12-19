---
name: The glued point cuts a wedge of two nontrivial connected spaces
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.connected, ~arg2.connected, arg1.subsingleton, arg2.subsingleton, result.has-cut-point]
status: lean
lean: TopologyByExample.ClosedPointWedge.hasCutPoint
lean_proof: >-
  fun hX hY h1 h2 ↦ or_iff_not_imp_left.mpr (fun hx ↦ or_iff_not_imp_left.mpr (fun hy ↦ by
    let := hX
    let := hY
    let := h1
    let := h2
    exact TopologyByExample.ClosedPointWedge.hasCutPoint hx hy))
---
## Statement

Suppose $X$ and $Y$ are [connected](../properties/connected.md), each
[has a closed point](../properties/has-closed-point.md) and each contains
at least two points. The [closed-point wedge](../operators/wedge.md)
$X\vee Y$ has a [cut point](../properties/has-cut-point.md).

## Proof

The wedge is [connected](wedge-connected.md). Removing the glued point
leaves the two punctured summands. Each is nonempty, and each is open
in the wedge since its basepoint was closed. They form a separation.
$\blacksquare$
