---
name: The category of wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.connected, ~result.second-category, arg1.second-category]
  - [~arg1.t1, ~arg1.connected, ~result.second-category, arg2.second-category]
  - [~arg1.t1, ~arg1.connected, ~arg1.second-category, ~arg2.second-category, ~arg2.second-countable, result.second-category]
  - [~arg1.t1, ~arg1.connected, ~arg1.second-category, ~arg2.second-category, ~arg1.second-countable, result.second-category]
  - [~arg1.t1, ~arg1.connected, ~arg1.second-category, ~arg2.compact, ~arg2.t2, result.second-category]
  - [~arg1.t2, ~arg1.connected, ~arg2.second-category, ~arg1.compact, result.second-category]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.isMeagre_or
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact fun h ↦ h2 (TopologyByExample.WedgeOfCopies.isMeagre_or (.inl h)), fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact fun h ↦ h2 (TopologyByExample.WedgeOfCopies.isMeagre_or (.inr h)), fun h0 h1 h2 h3 h4 ↦ by have := h0; have := h1; have := h2; have := h3; have := h4; exact TopologyByExample.WedgeOfCopies.not_isMeagre_of_secondCountable_right h2 h3, fun h0 h1 h2 h3 h4 ↦ by have := h0; have := h1; have := h2; have := h3; have := h4; exact TopologyByExample.WedgeOfCopies.not_isMeagre_of_secondCountable_left h2 h3, fun h0 h1 h2 h3 h4 ↦ by have := h0; have := h1; have := h2; have := h3; have := h4; exact TopologyByExample.WedgeOfCopies.not_isMeagre_of_locallyCompact_right h2, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.not_isMeagre_of_locallyCompact_left h2⟩"
---
## Statement

Let $X$ be a [connected](../properties/connected.md) [T₁ space](../properties/t1.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. If the wedge is of the [second category](../properties/second-category.md), then so are $X$ and $L$. Conversely, let $X$ and $L$ be of the second category. The wedge is of the second category if one of the two spaces is [second countable](../properties/second-countable.md) or is [compact](../properties/compact.md) and [Hausdorff](../properties/t2.md).

## Proof

The set $\{x_0\}$ is closed in $X$. It is not open, since $X$ is connected and has another point. So the vertex is a closed nowhere dense set of the wedge, and $\{x_0\}\times L$ is a closed nowhere dense set of $X\times L$. The complements of these two sets are homeomorphic open subspaces. So the wedge is meagre in itself if and only if $X\times L$ is.

If $X\times L$ is of the second category, then so are [both factors](product-second-category-factors.md). Conversely, the product of two spaces of the second category is of the second category if one of them has a [countable π-base](product-second-category-countable-pi-weight.md), in particular if it is second countable. It is also of the second category if one of them is [locally](product-locally-compact-second-category-left.md) [compact](product-locally-compact-second-category-right.md) and Hausdorff. $\blacksquare$
