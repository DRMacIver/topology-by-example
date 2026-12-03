---
name: Closed-point wedges and ultraconnected
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.ultraconnected, ~arg2.ultraconnected, result.ultraconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.ultraconnected, arg1.ultraconnected]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.ultraconnected, arg2.ultraconnected]
status: lean
lean: TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.ultraconnectedSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[ultraconnected](../properties/ultraconnected.md) if and only if both $X$ and $Y$ are ultraconnected.

## Proof

Both summands are continuous images of $X \vee Y$ via the two retractions. Conversely, if $X$ and $Y$ are ultraconnected and $\{x_0\}, \{y_0\}$ are closed, then $x_0 \in \overline{\{x\}}$ for every $x \in X$ and $y_0 \in \overline{\{y\}}$ for every $y \in Y$, so the glued point lies in the closure of every singleton of $X \vee Y$.
