---
name: The closed extension of a disconnected space has a cut point
kind: transfer
operator: closed-extension
clauses:
  - [arg1.connected, result.has-cut-point]
status: lean
lean: TopologyByExample.ClosedExtension.cut_of_disconnected
lean_proof: "Or.elim (Classical.em (PreconnectedSpace X)) Or.inl (fun h ↦ Or.inr (TopologyByExample.ClosedExtension.cut_of_disconnected h))"
---
## Statement

The [closed extension](../operators/closed-extension.md) of a disconnected
space has a [cut point](../properties/has-cut-point.md).

## Proof

Every nonempty open set contains the added point, so the extension is
connected. Removing that point recovers the original disconnected space.
$\blacksquare$
