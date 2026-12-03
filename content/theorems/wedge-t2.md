---
name: Closed-point wedges and Hausdorff
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.t2, ~arg2.t2, result.t2]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t2, arg1.t2]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.t2, arg2.t2]
status: lean
lean: TopologyByExample.ClosedPointWedge.t2Space_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.t2Space_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.t2Space_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[Hausdorff](../properties/t2.md) if and only if both $X$ and $Y$ are Hausdorff.

## Proof

Both summands embed into $X \vee Y$. Conversely, distinct points in the same summand are separated using disjoint open neighbourhoods in that summand (pasted with the other summand if one point is the glued point), and points in the two open complements $X \setminus \{x_0\}$ and $Y \setminus \{y_0\}$ are already separated by those disjoint open sets.
