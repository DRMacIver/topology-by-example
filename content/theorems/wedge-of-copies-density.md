---
name: Separability and disjoint open sets in wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.separable, ~arg2.separable, result.separable]
  - [~arg1.t1, ~result.separable, arg1.separable]
  - [~arg1.t1, ~result.separable, arg2.separable]
  - [~arg1.t1, ~result.countable-chain-condition, arg1.countable-chain-condition]
  - [~arg1.t1, ~result.countable-chain-condition, arg2.countable-chain-condition]
  - [~arg1.countable-chain-condition, ~arg2.separable, result.countable-chain-condition]
  - [~arg1.separable, ~arg2.countable-chain-condition, result.countable-chain-condition]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.ccc_factors
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.separableSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.separableSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.separableSpace_iff (X := X) (L := Y)).1 h1).2, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.ccc_factors h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact (TopologyByExample.WedgeOfCopies.ccc_factors h1).2, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.ccc_of_separableSpace_right h0, fun h0 h1 ↦ by have := h0; have := h1; exact TopologyByExample.WedgeOfCopies.ccc_of_separableSpace_left h1⟩"
---
## Statement

Let $X$ be a [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [separable](../properties/separable.md) if and only if $X$ and $L$ are. If it satisfies the [countable chain condition](../properties/countable-chain-condition.md), then so do $X$ and $L$. Conversely, the wedge satisfies this condition if one of the two spaces is separable and the other satisfies it.

## Proof

The wedge is a continuous image of $X\times L$. If $X$ and $L$ are separable, so is the product. If one of them is separable and the other satisfies the countable chain condition, then [their product satisfies it](product-countable-chain-condition-separable.md). Continuous images of separable spaces [are separable](continuous-image-separable.md), and continuous images of spaces with the countable chain condition [satisfy this condition](continuous-image-countable-chain-condition.md).

Conversely, $X$ is a continuous image of the wedge under the projection. The space $L$ is a continuous image of the complement of the vertex, which is the product $(X\setminus\{x_0\})\times L$ with $X\setminus\{x_0\}\ne\emptyset$. This complement is open in the wedge, and both properties pass to open subspaces. $\blacksquare$
