---
name: Nonempty products reflect hereditary connectedness
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.hereditarily-connected, arg1.hereditarily-connected]
  - [~result.hereditarily-connected, arg2.hereditarily-connected]
status: lean
lean: TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod
lean_proof: "⟨fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).1), fun h ↦ (let _ := h; (TopologyByExample.GapTransfers.hereditarilyConnectedSpace_of_prod (X := X) (Y := Y)).2)⟩"
---
## Statement

If $X$ and $Y$ are nonempty and their [product](../operators/product.md) $X \times Y$ is [hereditarily connected](../properties/hereditarily-connected.md), then both $X$ and $Y$ are hereditarily connected.

## Proof

Each factor embeds as a subspace of $X \times Y$, and hereditary connectedness passes to subspaces. $\blacksquare$
