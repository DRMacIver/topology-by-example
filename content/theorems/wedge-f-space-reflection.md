---
name: Closed-point wedges reflect the F-space property
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.f-space, arg1.f-space]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.f-space, arg2.f-space]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_fSpace_left
lean_proof: "⟨fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_left (Y := Y), fun hX hY h ↦ by let := hX; let := hY; let := h; exact TopologyByExample.CompactHausdorff.wedge_fSpace_right (X := X)⟩"
---
## Statement

If $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md) and $X \vee Y$ is an [F-space](../properties/f-space.md), then both $X$ and $Y$ are F-spaces.

## Proof

Collapsing the other summand to the glued point gives a continuous retraction from $X \vee Y$ onto each summand, and retracts of F-spaces are F-spaces. $\blacksquare$
