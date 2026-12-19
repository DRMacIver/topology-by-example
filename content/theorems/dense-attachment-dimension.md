---
name: Dimension of repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~arg1.dim-at-most-one, arg1.subsingleton, arg2.subsingleton, result.dim-at-most-one]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~result.dim-at-most-one, arg1.subsingleton, arg2.subsingleton, arg1.dim-at-most-one]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~arg1.finite-dimensional, arg1.subsingleton, arg2.subsingleton, result.finite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~result.finite-dimensional, arg1.subsingleton, arg2.subsingleton, arg1.finite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~arg1.countable-dimensional, arg1.subsingleton, arg2.subsingleton, result.countable-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~result.countable-dimensional, arg1.subsingleton, arg2.subsingleton, arg1.countable-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~arg1.weakly-infinite-dimensional, arg1.subsingleton, arg2.subsingleton, result.weakly-infinite-dimensional]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.dim-at-most-one, ~result.weakly-infinite-dimensional, arg1.subsingleton, arg2.subsingleton, arg1.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.DenseAttachment.dimension_iff
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.dimension_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.dimension_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.finite_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.finite_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.countable_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.countable_iff (X := X) (T := Y)).mp h5)),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.weak_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.weak_iff (X := X) (T := Y)).mp h5))⟩
---
## Statement

Let $X,T$ be nondegenerate Polish spaces, with $\dim T\le1$. For each of the following properties the [repeated dense attachment](../operators/dense-attachment.md) has the property if and only if $X$ does.

- Dimension at most one
- Finite dimension
- Countable dimension
- Weak infinite dimension

## Proof

The core and the leaves form a countable closed cover. The countable closed sum theorem gives the covering dimension bounds. Each leaf is a countable union of zero-dimensional sets, so adding the leaves also preserves countable dimension. For weak infinite dimension apply the [countable cover theorem](weakly-infinite-dimensional-countable-cover.md) to the core and the leaves. The converse assertions follow by passage to the closed core. $\blacksquare$
