---
name: Dispersion and fixed points in pruned frame attachments
kind: transfer
operator: pruned-frame-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg1.has-countable-dispersion-set, arg1.subsingleton, result.has-countable-dispersion-set]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.has-countable-dispersion-set, arg1.subsingleton, arg1.has-countable-dispersion-set]
  - [~arg1.separable, ~arg1.completely-metrizable, ~result.fixed-point-property, arg1.subsingleton]
status: lean
lean: TopologyByExample.PrunedFrameAttachment.dispersion_iff
lean_proof: >-
  ⟨fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.PrunedFrameAttachment.dispersion_iff hn).mpr h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact or_iff_not_imp_left.mpr (fun hn ↦ (TopologyByExample.PrunedFrameAttachment.dispersion_iff hn).mp h0),
  fun hs hc h0 ↦ by
    let := hs
    let := hc
    exact Classical.byContradiction (fun hn ↦ TopologyByExample.PrunedFrameAttachment.not_fixed hn h0)⟩
---
## Statement

Let $X$ be a nondegenerate Polish space and let $A$ be its
[pruned frame attachment](../operators/pruned-frame-attachment.md).
Then $A$ has a countable dispersion set exactly when $X$ does.
It also admits a fixed-point-free continuous self-map.

## Proof

A [countable dispersion set in the compact tree](frame-attachment-dispersion.md)
restricts to one in $T_*$. Given one in the core, remove it, every
point of attachment and one countable dispersion set in each leaf.
The trace of each leaf is clopen in the remainder, so every connected
subset of the remainder lies in a single leaf or in the core. Either
way it has at most one point. Restriction to the core gives the converse.

The projection onto the first leaf followed by projection onto its
initial frame still retracts onto that frame, since the whole first
stage survives. Compose with the
[fixed-point-free rotation](frame-attachment-fixed-points.md) and
inclusion.
