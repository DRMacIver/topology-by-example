---
name: Connectedness and dispersion in arcless attachments
kind: transfer
operator: arcless-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.connected, arg1.subsingleton, result.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.connected, arg1.subsingleton, arg1.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.totally-path-disconnected, arg1.subsingleton, result.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.totally-path-disconnected, arg1.subsingleton, arg1.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.punctiform, arg1.subsingleton]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.has-countable-dispersion-set, arg1.subsingleton]
status: lean
lean: TopologyByExample.AttachmentModel.connected_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.connected_iff TopologyByExample.pseudoArcModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.pseudoArcModel hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.AttachmentModel.tpd_iff TopologyByExample.pseudoArcModel hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.AttachmentModel.not_punctiform TopologyByExample.pseudoArcModel hn h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.ArclessAttachmentOp.no_dispersion hn h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[arcless attachment](../operators/arcless-attachment.md).
The spaces $X$ and $A$ agree on [connectedness](../properties/connected.md)
and [total path disconnectedness](../properties/totally-path-disconnected.md).
Moreover $A$ contains a nondegenerate continuum and has no
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

The tree $T$ is connected since each finite stage is connected and
their increasing union is dense. Indeed, replacing all coordinates
past a given stage by $o$ yields a point of that stage and these
truncations converge to the original point. Every leaf meets the core,
so connectedness passes from $X$ to $A$ and back by projection.

Every path in $T$ is constant in each pseudo-arc coordinate. Thus a
path in $A$ can vary only in its projection to $X$, and every path
in $X$ occurs in the core. Each leaf contains the initial pseudo-arc,
a nondegenerate continuum without a countable dispersion set.
Intersecting a countable dispersion set with this copy would give one
there.
