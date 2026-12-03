---
name: Closed-point wedges and normal
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.normal, ~arg2.normal, result.normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.normal, arg1.normal]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.normal, arg2.normal]
status: lean
lean: TopologyByExample.ClosedPointWedge.normalSpace_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; let := h1; let := h2; exact TopologyByExample.ClosedPointWedge.normalSpace_iff.mpr ⟨inferInstance, inferInstance⟩, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.normalSpace_iff.mp h).2⟩"
---
## Statement

For spaces $X$ and $Y$ that each
[have a closed point](../properties/has-closed-point.md), the
[closed-point wedge sum](../operators/wedge.md) $X \vee Y$ is
[normal](../properties/normal.md) if and only if both $X$ and $Y$ are normal.

## Proof

Both summands sit as closed subspaces of $X \vee Y$. Conversely, given disjoint closed sets $A, B \subseteq X \vee Y$, at least one (say $B$) avoids the glued point; enlarging $A$ by the basepoint in each summand and separating the resulting disjoint closed pairs in $X$ and $Y$ yields disjoint open neighbourhoods whose unions separate $A$ and $B$ in $X \vee Y$.
