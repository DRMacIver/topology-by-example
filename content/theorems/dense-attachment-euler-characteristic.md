---
name: Euler characteristics of repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.pointed-contractions, ~arg1.euler-characteristic-zero, arg1.subsingleton, arg2.subsingleton, result.euler-characteristic-zero]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.pointed-contractions, ~result.euler-characteristic-zero, arg1.subsingleton, arg2.subsingleton, arg1.euler-characteristic-zero]
status: lean
lean: TopologyByExample.DenseAttachment.eulerCharacteristicZeroSpace_iff
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.eulerCharacteristicZeroSpace_iff (X := X) (T := Y) h4).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.eulerCharacteristicZeroSpace_iff (X := X) (T := Y) h4).mp h5)⟩
---
## Statement

Let $X$ and $T$ be nondegenerate [Polish](../properties/polish.md) spaces, and suppose that $T$ admits
[pointed contractions](../properties/pointed-contractions.md) at all points. Then the
[repeated dense attachment](../operators/dense-attachment.md) $\mathcal D(X,T)$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md) if and only if $X$ does.

## Proof

Contracting each leaf to its root, with the root fixed, gives a
[deformation retraction onto the core](dense-attachment-paths.md). The core is homeomorphic to $X$.
Homotopy equivalent spaces have isomorphic rational homology, so one has Euler characteristic zero
exactly when the other does.
$\blacksquare$
