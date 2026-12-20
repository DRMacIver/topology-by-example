---
name: Fixed points on repeated dense attachments
kind: transfer
operator: dense-attachment
clauses:
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.fixed-point-property, ~arg1.fixed-point-property, arg1.subsingleton, arg2.subsingleton, result.fixed-point-property]
  - [~arg1.separable, ~arg1.completely-metrizable, ~arg2.separable, ~arg2.completely-metrizable, ~arg2.fixed-point-property, ~result.fixed-point-property, arg1.subsingleton, arg2.subsingleton, arg1.fixed-point-property]
status: lean
lean: TopologyByExample.DenseAttachment.fixed_iff
lean_proof: >-
  ⟨fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ (TopologyByExample.DenseAttachment.fixed_iff (X := X) (T := Y)).mpr h5),
  fun h0 h1 h2 h3 h4 h5 ↦ by
    let := h0
    let := h1
    let := h2
    let := h3
    let := h4
    exact TopologyByExample.DenseAttachment.of_nontrivial
      (fun [Nontrivial X] [Nontrivial Y] ↦ ((TopologyByExample.DenseAttachment.fixed_iff (X := X) (T := Y)).mp h5))⟩
---
## Statement

Suppose $X,T$ are nondegenerate Polish spaces and $T$ has the [fixed-point property](../properties/fixed-point-property.md). The [repeated dense attachment](../operators/dense-attachment.md) has the fixed-point property if and only if $X$ does.

## Proof

The core is a retract. Conversely suppose $X$ has the fixed-point property. Given a continuous self-map, restrict it to the core and project back. A fixed point $x$ of this composite is either already fixed or maps into a leaf away from its root. In the latter case the root of this leaf is $x$. Restrict the map to that leaf and project onto its varying coordinate. This continuous self-map of $T$ moves the root, so it has a fixed point away from the root. The value of a nonroot coordinate determines the entire point of the attachment. Thus the original map fixes this point. $\blacksquare$
