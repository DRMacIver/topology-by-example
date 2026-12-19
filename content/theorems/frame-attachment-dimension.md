---
name: Dimension of frame attachments
kind: transfer
operator: frame-attachment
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
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.dimension_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.finite_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.countable_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.weak_iff TopologyByExample.frameModel hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
The spaces $A$ and $X$ agree on dimension at most one, finite
dimensionality, countable dimensionality and weak infinite dimensionality.

## Proof

The tree is compact metrizable with a
[countable dispersion set](frame-attachment-dispersion.md), hence
has [dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).
The [closed cover argument](arcless-attachment-dimension.md) applies
to the core and these countably many leaves.
