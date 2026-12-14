---
name: Closed extensions of nonempty spaces reflect having a closed point
kind: transfer
operator: closed-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.has-closed-point, arg1.has-closed-point]
status: lean
lean: TopologyByExample.GapTransfers.hasClosedPoint_closedExtension_iff
lean_proof: "fun h ↦ (let _ := h; TopologyByExample.GapTransfers.hasClosedPoint_closedExtension_iff.1 h)"
---
## Statement

If $X$ is nonempty and its [closed extension](../operators/closed-extension.md) [has a closed point](../properties/has-closed-point.md), then $X$ has a closed point.

## Proof

Because the adjoined point is dense, it is not closed when $X$ is nonempty; hence any closed singleton lies in $X$ and is closed in $X$. $\blacksquare$
