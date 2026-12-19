---
name: Polishness and local compactness of repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, arg1.subsingleton, arg2.subsingleton, result.separable]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, arg1.subsingleton, arg2.subsingleton, result.completely-metrizable]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.nowhere-locally-compact, arg1.subsingleton, arg2.subsingleton, result.nowhere-locally-compact]
status: lean
lean: TopologyByExample.DenseAttachment.polish
lean_proof: >-
  ⟨fun h0 h1 h2 h3 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ by have := TopologyByExample.DenseAttachment.polish (X := X) (T := Y); infer_instance),
  fun h0 h1 h2 h3 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ by have := TopologyByExample.DenseAttachment.polish (X := X) (T := Y); infer_instance),
  fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ TopologyByExample.DenseAttachment.nowhere (X := X) (T := Y))⟩
---
## Statement

For nondegenerate Polish spaces $X,T$, the [repeated dense attachment](../operators/dense-attachment.md) $\mathcal D(X,T)$ is Polish. If $T$ is [nowhere locally compact](../properties/nowhere-locally-compact.md), so is the attachment.

## Proof

The defining conditions are closed in a countable product of Polish spaces. Every nonempty open set meets a leaf. Indeed, if it meets the core, its trace there contains an attachment point by density. A compact set containing such an open set would project in the corresponding coordinate to a compact subset of $T$ containing a nonempty open set. $\blacksquare$
