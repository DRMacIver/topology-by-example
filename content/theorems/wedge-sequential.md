---
name: Closed-point wedge is sequential iff both summands are
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.sequential, ~arg2.sequential, result.sequential]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequential, arg1.sequential]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.sequential, arg2.sequential]
status: lean
lean: TopologyByExample.CompactHausdorff.wedge_sequential_iff
lean_proof: "⟨fun hX hY h1 h2 ↦ by let := hX; let := hY; exact (TopologyByExample.CompactHausdorff.wedge_sequential_iff).mpr ⟨h1, h2⟩, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).1, fun hX hY h ↦ by let := hX; let := hY; exact ((TopologyByExample.CompactHausdorff.wedge_sequential_iff).mp h).2⟩"
---
## Statement

The [closed-point wedge](../operators/wedge.md) $X \vee Y$ is [sequential](../properties/sequential.md) if and only if both $X$ and $Y$ are sequential.

## Proof

Forward transfer holds because $X \vee Y$ is a quotient of the sequential disjoint union $X \oplus Y$. Conversely, $X$ and $Y$ embed as closed subspaces of $X \vee Y$, and closed subspaces inherit sequentiality. $\blacksquare$
