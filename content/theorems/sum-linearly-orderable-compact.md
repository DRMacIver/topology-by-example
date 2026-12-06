---
name: Disjoint sums of compact spaces and linear orderability
kind: transfer
operator: sum
clauses:
  - [~arg1.compact, ~arg2.compact, ~arg1.linearly-orderable, ~arg2.linearly-orderable, result.linearly-orderable]
  - [~arg1.compact, ~arg2.compact, ~result.linearly-orderable, arg1.linearly-orderable]
  - [~arg1.compact, ~arg2.compact, ~result.linearly-orderable, arg2.linearly-orderable]
status: lean
lean: TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact
lean_proof: "⟨fun h1 h2 hX hY ↦ by let := h1; let := h2; exact (TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mpr ⟨hX, hY⟩, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).1, fun h1 h2 h ↦ by let := h1; let := h2; exact ((TopologyByExample.CompactHausdorff.sum_linearlyOrderable_iff_of_compact).mp h).2⟩"
---
## Statement

For [compact](../properties/compact.md) spaces $X$ and $Y$, the [disjoint sum](../operators/sum.md) $X \sqcup Y$ is [linearly orderable](../properties/linearly-orderable.md) if and only if both $X$ and $Y$ are linearly orderable.

## Proof

If $X$ and $Y$ carry linear orders generating their topologies, place all points of $X$ below all points of $Y$. When both are nonempty, compactness supplies a maximum of $X$ and a minimum of $Y$, so both summands are open rays in the concatenated order and the order topology coincides with the disjoint sum topology. Conversely, every compact subspace of a linearly orderable space inherits a linear order whose order topology is Hausdorff and coarser than the compact subspace topology, hence equal to it. $\blacksquare$
