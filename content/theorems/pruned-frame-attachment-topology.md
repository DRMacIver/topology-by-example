---
name: Topology of pruned frame attachments
kind: transfer
operator: pruned-frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.separable]
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.completely-metrizable]
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.nowhere-locally-compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.connected, arg1.subsingleton, result.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.connected, arg1.subsingleton, arg1.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.totally-path-disconnected, arg1.subsingleton, result.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.totally-path-disconnected, arg1.subsingleton, arg1.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.punctiform, arg1.subsingleton]
status: lean
lean: TopologyByExample.AttachmentModel.polish_of_polish
lean_proof: >-
  ⟨fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.AttachmentModel.polish_of_polish TopologyByExample.prunedFrameModel hn; infer_instance),
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.AttachmentModel.polish_of_polish TopologyByExample.prunedFrameModel hn; infer_instance),
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ TopologyByExample.PrunedFrameAttachment.nowhere hn),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.prunedFrameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.prunedFrameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.prunedFrameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.PrunedFrameAttachment.not_punctiform hn h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[pruned frame attachment](../operators/pruned-frame-attachment.md).
Then $A$ is Polish and [nowhere locally compact](../properties/nowhere-locally-compact.md).
It contains a nondegenerate continuum. It agrees with $X$ on
connectedness and total path disconnectedness.

## Proof

Every nonempty open subset of the compact tree $T$ contains a mark.
The child frame at that mark meets the open set, so the open set
contains a mark on this child too. Repeating gives marks on frames
of arbitrarily large index. A mark on such a frame has a nonbase
coordinate at that index, so each finite stage is closed with empty
interior. By Baire category the points outside all finite stages
are dense. Second countability gives a countable dense subset $D$
of these points.

The space $T_*=T\setminus D$ is Polish since it is a $G_\delta$.
It still contains the dense connected union of the finite stages.
A compact subset of $T_*$ is closed in $T$. If it contained a
nonempty relatively open set, density of $T_*$ would force it
to contain a nonempty open set of $T$, contradicting density of $D$.

The attachment $A$ is closed in $X\times T_*^{\mathbb N}$ by the
[coordinate conditions](arcless-attachment-compactness.md), so
is Polish. Every nonempty open subset of $A$ meets a leaf, by
density of the attachment points in the core. A compact set with
nonempty interior would therefore meet a closed leaf in a compact
set with nonempty relative interior. This is impossible.

The initial frame is a nondegenerate continuum in each leaf, and
every path in $T_*$ is constant since this holds in $T$. The
[connectedness and path arguments](frame-attachment-connectedness.md)
apply without change.
