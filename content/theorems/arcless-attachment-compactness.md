---
name: Polishness and compactness of arcless attachments
kind: transfer
operator: arcless-attachment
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
lean: TopologyByExample.ArclessAttachmentOp.polish_of_polish
lean_proof: >-
  ⟨fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.ArclessAttachmentOp.polish_of_polish hn; infer_instance),
  fun hs hc ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ by have := TopologyByExample.ArclessAttachmentOp.polish_of_polish hn; infer_instance),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.ArclessAttachmentOp.not_nowhere hn h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.compact_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.compact_iff hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.locallyCompact_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.locallyCompact_iff hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.sigmaCompact_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.ArclessAttachmentOp.sigmaCompact_iff hn).mp h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[arcless attachment](../operators/arcless-attachment.md).
Then $A$ is Polish and has a point with a compact neighbourhood.
The spaces $X$ and $A$ agree on [compactness](../properties/compact.md),
[local compactness](../properties/locally-compact.md) and
[$\sigma$-compactness](../properties/sigma-compact.md).

## Proof

The equations defining the tree $T$ are closed conditions in a
countable product of compact metric spaces. Thus $T$ is compact
metrizable. The attachment is closed in $X\times T^{\mathbb N}$.
Indeed, two coordinates away from their roots, or one such coordinate
$n$ with first coordinate different from $d_n$, witness nonmembership
on an open set. This proves Polishness and gives compactness and local
compactness whenever $X$ has the corresponding property.

The core is closed, so both properties pass back to $X$. The same
holds for $\sigma$-compactness, which passes to $A$ by adjoining
countably many compact leaves. Finally the complement of the root
in a leaf is open in $A$, so every point there has the whole leaf
as a compact neighbourhood.
