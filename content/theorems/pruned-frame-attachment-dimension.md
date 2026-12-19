---
name: Dimension of pruned frame attachments
kind: transfer
operator: pruned-frame-attachment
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
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.prunedFrameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.prunedFrameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.prunedFrameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.prunedFrameModel hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[pruned frame attachment](../operators/pruned-frame-attachment.md).
The spaces $A$ and $X$ agree on dimension at most one, finite
dimensionality, countable dimensionality and weak infinite dimensionality.

## Proof

The compact tree has a [countable dispersion set](frame-attachment-dispersion.md).
The [dimension bound for subspaces](dispersion-sigma-compact-subspace-dimension.md)
therefore applies to the pruned tree.

The [closed cover proof](arcless-attachment-dimension.md) now applies.
Each leaf is separable metrizable and finite-dimensional, hence
countable-dimensional and weakly infinite-dimensional. Compactness
of the leaves is unnecessary for these union arguments.
