---
name: Symmetries and cut points of repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~result.rigid, arg1.subsingleton, arg2.subsingleton]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~arg1.connected, arg1.subsingleton, arg2.subsingleton, result.has-cut-point]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.connected, ~result.biconnected, arg1.subsingleton, arg2.subsingleton]
status: lean
lean: TopologyByExample.DenseAttachment.not_rigid
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.small_of
      (fun [Nontrivial X] [Nontrivial Y] ↦ TopologyByExample.DenseAttachment.not_rigid (X := X) (T := Y)) h4,
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    let := h5
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ TopologyByExample.DenseAttachment.cut (X := X) (T := Y)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.small_of
      (fun [Nontrivial X] [Nontrivial Y] ↦ TopologyByExample.DenseAttachment.not_biconnected (X := X) (T := Y)) h5⟩
---
## Statement

Let $X,T$ be nondegenerate Polish spaces. The [repeated dense attachment](../operators/dense-attachment.md) is not [rigid](../properties/rigid.md). If $T$ is connected, the attachment is not [biconnected](../properties/biconnected.md). If both spaces are connected it [has a cut point](../properties/has-cut-point.md).

## Proof

Interchange coordinates zero and one. The two leaves have the same root, so this permutation restricts to a nonidentity homeomorphism. Density gives leaves over two different points. When $T$ is connected these are [disjoint nondegenerate connected subspaces](disjoint-connected-subsets-of-biconnected.md), which a biconnected space cannot contain. When both factors are connected the union is connected, but removing a root separates one of its punctured leaves from the rest. Indeed the punctured leaf is open and its only possible additional limit point is the deleted root. $\blacksquare$
