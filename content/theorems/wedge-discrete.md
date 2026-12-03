---
name: Closed-point wedges and discrete
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.discrete, ~arg2.discrete, result.discrete]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.discrete, arg1.discrete]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.discrete, arg2.discrete]
status: lean
lean: TopologyByExample.ClosedPointWedge.discreteTopology_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.discreteTopology_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.discreteTopology_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[discrete](../properties/discrete.md) if and only if both $X$ and $Y$ are discrete.

## Proof

Both summands embed into $X \vee Y$, and conversely a subset of $X \vee Y$ is open whenever its preimages in both discrete summands are open, which holds for every subset.
