---
name: Open extensions of nonempty spaces and almost discreteness
kind: transfer
operator: open-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.discrete, result.almost-discrete]
  - [~result.almost-discrete, arg1.discrete]
status: lean
lean: TopologyByExample.GapTransfers.almostDiscreteSpace_openExtension_iff
lean_proof: "⟨fun h ↦ (let _ := h; TopologyByExample.GapTransfers.almostDiscreteSpace_openExtension_iff.2 h), fun h ↦ TopologyByExample.GapTransfers.almostDiscreteSpace_openExtension_iff.1 h⟩"
---
## Statement

For nonempty $X$, the [open extension](../operators/open-extension.md) of $X$ is [almost discrete](../properties/almost-discrete.md) if and only if $X$ is [discrete](../properties/discrete.md).

## Proof

When $X$ is nonempty, the adjoined point is not isolated, and a point of $X$ is isolated in the open extension if and only if it is isolated in $X$. $\blacksquare$
