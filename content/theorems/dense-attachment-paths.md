---
name: Paths and contractions in repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~arg1.connected, arg1.subsingleton, arg2.subsingleton, result.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~result.connected, arg1.subsingleton, arg2.subsingleton, arg1.connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~arg2.locally-connected, ~arg1.locally-connected, arg1.subsingleton, arg2.subsingleton, result.locally-connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~arg2.locally-connected, ~result.locally-connected, arg1.subsingleton, arg2.subsingleton, arg1.locally-connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.path-connected, ~arg1.path-connected, arg1.subsingleton, arg2.subsingleton, result.path-connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.path-connected, ~result.path-connected, arg1.subsingleton, arg2.subsingleton, arg1.path-connected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.totally-path-disconnected, ~arg1.totally-path-disconnected, arg1.subsingleton, arg2.subsingleton, result.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.totally-path-disconnected, ~result.totally-path-disconnected, arg1.subsingleton, arg2.subsingleton, arg1.totally-path-disconnected]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.pointed-contractions, ~arg1.contractible, arg1.subsingleton, arg2.subsingleton, result.contractible]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.pointed-contractions, ~result.contractible, arg1.subsingleton, arg2.subsingleton, arg1.contractible]
status: lean
lean: TopologyByExample.DenseAttachment.connected_iff
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.connected_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.connected_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 h6 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    let := h5
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.local_iff (X := X) (T := Y)).mpr h6),
  fun h0 h1 h2 h3 h4 h5 h6 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    let := h5
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.local_iff (X := X) (T := Y)).mp h6)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.path_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.path_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.tpd_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.tpd_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.contraction_iff (X := X) (T := Y) h4).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.contraction_iff (X := X) (T := Y) h4).mp h5))⟩
---
## Statement

Let $X,T$ be nondegenerate Polish spaces. If $T$ is connected, path connected or totally path disconnected, respectively, then the [repeated dense attachment](../operators/dense-attachment.md) has that property exactly when $X$ does. For connected, locally connected $T$, the same equivalence holds for local connectedness. If $T$ admits [pointed contractions](../properties/pointed-contractions.md) at all points, the attachment is contractible exactly when $X$ is.

## Proof

The core is a retract. Connected leaves meeting a connected core give a connected union. Paths from leaf points to their roots give the corresponding path connectedness assertion. When every path in both factors is constant, each coordinate of a path in the attachment is constant.

For local connectedness, off the core one works in an open punctured leaf. At a core point take a basic product neighbourhood. Shrink the open set in the core and the finitely many restricted coordinate neighbourhoods to connected open neighbourhoods. The resulting trace is connected, since each nonempty leaf trace is connected and meets the connected core trace. Conversely a retraction is a quotient map, and the inverse image of a component of an open set is a union of components of the open preimage.

Contract each leaf to its root, keeping the root fixed. The coordinate homotopies combine to give a deformation retraction onto the core by product continuity. $\blacksquare$
