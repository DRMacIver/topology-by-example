---
name: Dimension of arcless attachments
kind: transfer
operator: arcless-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.dim-at-most-one, arg1.subsingleton, result.dim-at-most-one]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.dim-at-most-one, arg1.subsingleton, arg1.dim-at-most-one]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.finite-dimensional, arg1.subsingleton, result.finite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.finite-dimensional, arg1.subsingleton, arg1.finite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.countable-dimensional, arg1.subsingleton, result.countable-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.countable-dimensional, arg1.subsingleton, arg1.countable-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.weakly-infinite-dimensional, arg1.subsingleton, result.weakly-infinite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.weakly-infinite-dimensional, arg1.subsingleton, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.AttachmentModel.dimension_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.pseudoArcModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.pseudoArcModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.pseudoArcModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.pseudoArcModel hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[arcless attachment](../operators/arcless-attachment.md).
The spaces $X$ and $A$ agree on
[dimension at most one](../properties/dim-at-most-one.md),
[finite dimensionality](../properties/finite-dimensional.md),
[countable dimensionality](../properties/countable-dimensional.md) and
[weak infinite dimensionality](../properties/weakly-infinite-dimensional.md).

## Proof

Each finite stage of the tree is a finite closed union of pseudo-arcs
and has dimension at most one by the
[closed sum theorem](covering-dimension-countable-closed-sum.md).
The tree is the inverse limit of these stages under truncation. Any
finite open cover has a finite refinement by cylinders, by compactness.
All these cylinders come from a common stage. Since truncation is
onto, they give a cover there, and pulling back a refinement of
order at most two proves the same bound for the tree.

The core and the countably many leaves form a closed cover of $A$.
The closed sum theorem therefore preserves every dimension bound
of at least one. Each leaf is a finite-dimensional compact metric
space, hence [countable-dimensional](finite-dimensional-second-countable-regular-implies-countable-dimensional.md)
and therefore [weakly infinite-dimensional](countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md).
Countable covers by zero-dimensional subspaces can be combined, and the [countable union theorem](weakly-infinite-dimensional-countable-cover.md)
gives weak infinite dimensionality in this metrizable space. All
four properties pass back to the closed core.
