---
name: Projective covering properties on closed discrete subspaces
kind: general
concerns: {properties: [normal, collectionwise-hausdorff, projectively-sigma-compact, projectively-menger, projectively-hurewicz, projectively-rothberger, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.ClosedHereditary.closed_discrete
---
## Statement

In a [normal](../properties/normal.md)
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
space, closed discrete subspaces inherit
[projective σ-compactness](../properties/projectively-sigma-compact.md),
the [projective Menger](../properties/projectively-menger.md),
[projective Hurewicz](../properties/projectively-hurewicz.md) and
[projective Rothberger](../properties/projectively-rothberger.md) properties,
and the [projective γ property](../properties/projectively-gamma.md).

## Proof

Each such subspace is the
[continuous image of a closed $G_\delta$](closed-discrete-image-of-closed-gdelta.md).
The [closed $G_\delta$ inherits the property](projective-closed-gdelta-normal.md).
Every separable metrizable image of the discrete subspace is also
a continuous image of the closed $G_\delta$ by composition. $\blacksquare$
