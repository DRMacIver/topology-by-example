---
name: Connectedness and paths in frame attachments
kind: transfer
operator: frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.connected, arg1.subsingleton, result.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.connected, arg1.subsingleton, arg1.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.totally-path-disconnected, arg1.subsingleton, result.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.totally-path-disconnected, arg1.subsingleton, arg1.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.punctiform, arg1.subsingleton]
status: lean
lean: TopologyByExample.AttachmentModel.connected_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.frameModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.frameModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.AttachmentModel.not_punctiform TopologyByExample.frameModel hn h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[frame attachment](../operators/frame-attachment.md).
The spaces $A$ and $X$ agree on [connectedness](../properties/connected.md)
and [total path disconnectedness](../properties/totally-path-disconnected.md).
Also $A$ contains a nondegenerate continuum.

## Proof

Each edge is connected. Since the edges join the vertices in a
connected graph, the frame is connected. Its tree is connected by
density of the increasing union of finite stages. Each leaf is thus
a nondegenerate continuum meeting the core. This proves connectedness
when $X$ is connected, and projection gives the converse.

Every path in $K$ is constant since it lies in the
[iterated radial sine continuum](../spaces/arcless-hereditarily-decomposable-continuum/totally-path-disconnected.md).
Hence every path in the frame, and then in the tree, is constant
in every coordinate. A path in $A$ can vary only in its projection
to $X$, and paths in $X$ occur in the core.
