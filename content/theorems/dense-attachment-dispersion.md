---
name: Punctiformity and countable dispersion in repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg1.punctiform, ~arg2.punctiform, arg1.subsingleton, arg2.subsingleton, result.punctiform]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~result.punctiform, arg1.subsingleton, arg2.subsingleton, arg1.punctiform]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~result.punctiform, arg1.subsingleton, arg2.subsingleton, arg2.punctiform]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg1.has-countable-dispersion-set, ~arg2.has-countable-dispersion-set, arg1.subsingleton, arg2.subsingleton, result.has-countable-dispersion-set]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~result.has-countable-dispersion-set, arg1.subsingleton, arg2.subsingleton, arg1.has-countable-dispersion-set]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~result.has-countable-dispersion-set, arg1.subsingleton, arg2.subsingleton, arg2.has-countable-dispersion-set]
status: lean
lean: TopologyByExample.DenseAttachment.punctiform_iff
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.punctiform_iff (X := X) (T := Y)).mpr ⟨h4, h5⟩),
  fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.punctiform_iff (X := X) (T := Y)).mp h4).1),
  fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.punctiform_iff (X := X) (T := Y)).mp h4).2),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.dispersion_iff (X := X) (T := Y)).mpr ⟨h4, h5⟩),
  fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.dispersion_iff (X := X) (T := Y)).mp h4).1),
  fun h0 h1 h2 h3 h4 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.dispersion_iff (X := X) (T := Y)).mp h4).2)⟩
---
## Statement

For nondegenerate Polish spaces $X,T$, the [repeated dense attachment](../operators/dense-attachment.md) is [punctiform](../properties/punctiform.md) exactly when both spaces are. It admits a [countable dispersion set](../properties/has-countable-dispersion-set.md) exactly when both spaces do.

## Proof

Both properties pass to subspaces. For the converse, project a compact connected subset onto each coordinate. When both spaces are punctiform every projection is a singleton or empty.

For countable dispersion remove a countable dispersion set from the core, one from each leaf, and all roots. Each punctured leaf is clopen after these deletions. Any remaining connected set either lies in one such leaf or stays in the core, so it has at most one point. $\blacksquare$
