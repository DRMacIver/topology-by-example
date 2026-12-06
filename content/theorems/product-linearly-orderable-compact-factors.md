---
name: Products of nonempty compact spaces reflect linear orderability
kind: transfer
operator: product
clauses:
  - [~arg1.compact, ~result.linearly-orderable, arg1.linearly-orderable]
  - [~arg2.compact, ~result.linearly-orderable, arg2.linearly-orderable]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.CompactHausdorff.product_linearlyOrderable_left
lean_proof: "⟨fun h1 h ↦ by let := h1; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_left h, fun h2 h ↦ by let := h2; exact TopologyByExample.CompactHausdorff.product_linearlyOrderable_right h⟩"
---
## Statement

If $X$ and $Y$ are nonempty and $X \times Y$ is [linearly orderable](../properties/linearly-orderable.md), then each [compact](../properties/compact.md) factor is linearly orderable.

## Proof

Each factor embeds as a closed fibre inside $X \times Y$. When a factor is compact, the inherited linear order induces a Hausdorff topology coarser than the compact subspace topology, so the two topologies coincide. $\blacksquare$
