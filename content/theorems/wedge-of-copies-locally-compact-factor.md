---
name: Metacompact wedges of copies with a locally compact factor
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t1, ~arg1.metacompact, ~arg2.t2, ~arg2.sigma-compact, ~arg2.locally-compact, result.metacompact]
  - [~arg1.t2, ~arg1.sigma-compact, ~arg1.locally-compact, ~arg2.metacompact, result.metacompact]
  - [~arg1.t1, ~arg1.metacompact, ~arg2.discrete, result.metacompact]
  - [~arg1.t1, ~arg1.countably-metacompact, ~arg2.t2, ~arg2.sigma-compact, ~arg2.locally-compact, result.countably-metacompact]
  - [~arg1.t2, ~arg1.sigma-compact, ~arg1.locally-compact, ~arg2.countably-metacompact, result.countably-metacompact]
  - [~arg1.t1, ~arg1.countably-metacompact, ~arg2.discrete, result.countably-metacompact]
  - [~arg1.t1, ~arg1.countably-metacompact, ~arg2.compact, result.countably-metacompact]
  - [~arg1.t1, ~arg1.compact, ~arg2.countably-metacompact, result.countably-metacompact]
  - [~arg1.t1, ~arg1.sequential, ~arg1.countably-metacompact, ~arg2.countably-compact, result.countably-metacompact]
  - [~arg1.t1, ~arg1.countably-compact, ~arg2.sequential, ~arg2.countably-metacompact, result.countably-metacompact]
conditions: [arg1.nonempty, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.metacompactSpace_of_prod
lean_proof: "⟨fun h0 h1 h2 h3 h4 ↦ by have := h0; have := h1; have := h2; have := h3; have := h4; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_locallyCompact_right, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_locallyCompact_left, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.metacompactSpace_of_discrete_right, fun h0 h1 h2 h3 h4 ↦ by have := h0; have := h1; have := h2; have := h3; have := h4; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_locallyCompact_right, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_locallyCompact_left, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_discrete_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_compact_right, fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_compact_left, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_countablyCompact_right, fun h0 h1 h2 h3 ↦ by have := h0; have := h1; have := h2; have := h3; exact TopologyByExample.WedgeOfCopies.countablyMetacompactSpace_of_countablyCompact_left⟩"
---
## Statement

Let $X$ be a nonempty [T₁ space](../properties/t1.md), let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$.

- Let one of the two spaces be [σ-compact](../properties/sigma-compact.md), [locally compact](../properties/locally-compact.md) and [Hausdorff](../properties/t2.md), or let $L$ be [discrete](../properties/discrete.md). If the other space is [metacompact](../properties/metacompact.md) or [countably metacompact](../properties/countably-metacompact.md), then the wedge has the same property.
- The wedge is countably metacompact if one of the two spaces is countably metacompact and the other is [compact](../properties/compact.md).
- The wedge is countably metacompact if one of the two spaces is countably metacompact and [sequential](../properties/sequential.md) and the other is [countably compact](../properties/countably-compact.md).

## Proof

By the argument in the proof of the theorem on [covering properties](wedge-of-copies-coverings.md) the wedge is metacompact or countably metacompact if $X\times L$ is. So it is enough to consider the product. The case of a compact factor is the theorem on [products with a compact factor](product-countably-metacompact-compact-factor.md). The first case is contained in the theorem on [products with a σ-compact locally compact factor](product-sigma-locally-compact-covering.md), and the last one in the theorem on [products of a sequential and a countably compact space](product-sequential-countably-compact-factor.md). If $L$ is discrete, then the product is the union of the disjoint open copies $X\times\{l\}$ of $X$, and the union of point-finite open refinements on these copies is point-finite. $\blacksquare$
