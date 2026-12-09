---
name: Disjoint sum reflects being a P-space
kind: transfer
operator: sum
clauses:
  - [~result.p-space, arg1.p-space]
  - [~result.p-space, arg2.p-space]
status: lean
lean: TopologyByExample.sum_pSpace_reflects_left
lean_proof: ⟨fun h ↦ TopologyByExample.sum_pSpace_reflects_left (X := X) (Y := Y) h,
  fun h ↦ TopologyByExample.sum_pSpace_reflects_right (X := X) (Y := Y) h⟩
---
## Statement

If a disjoint sum $X \sqcup Y$ is a [P-space](../properties/p-space.md), then both $X$ and $Y$ are P-spaces.

## Proof

Each summand embeds as an open subspace of $X \sqcup Y$. The image of any $G_\delta$ subset of $X$ is a $G_\delta$ subset of $X \sqcup Y$, hence open in $X \sqcup Y$, and its preimage in $X$ is therefore open. The argument for $Y$ is symmetric. $\blacksquare$
