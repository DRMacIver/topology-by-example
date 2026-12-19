---
name: Polishness and compactness of frame attachments
kind: transfer
operator: frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.separable]
  - [~arg1.separable, ~arg1.completely-metrizable, arg1.subsingleton, result.completely-metrizable]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.nowhere-locally-compact, arg1.subsingleton]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.compact, arg1.subsingleton, result.compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.compact, arg1.subsingleton, arg1.compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.locally-compact, arg1.subsingleton, result.locally-compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.locally-compact, arg1.subsingleton, arg1.locally-compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.sigma-compact, arg1.subsingleton, result.sigma-compact]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.sigma-compact, arg1.subsingleton, arg1.sigma-compact]
status: lean
lean: TopologyByExample.AttachmentModel.polish_of_polish
lean_proof: >-
  ⟨fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.AttachmentModel.polish_of_polish TopologyByExample.frameModel hn; infer_instance),
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.AttachmentModel.polish_of_polish TopologyByExample.frameModel hn; infer_instance),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.AttachmentModel.not_nowhere TopologyByExample.frameModel hn h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.compact_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.compact_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.locallyCompact_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.locallyCompact_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.sigmaCompact_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.sigmaCompact_iff TopologyByExample.frameModel hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
Then $A$ is Polish, has a point with a compact neighbourhood and
agrees with $X$ on compactness, local compactness and $\sigma$-compactness.

## Proof

The frame $B$ is a finite union of compact metrizable edges in $K^4$.
The compatible tuples forming the tree $T$ are closed in the
countable power of $B$, so $T$ is compact metrizable too.
The [closed product argument](arcless-attachment-compactness.md)
therefore applies to this choice of leaves. In particular the
punctured part of any leaf is open and contained in that compact leaf.
