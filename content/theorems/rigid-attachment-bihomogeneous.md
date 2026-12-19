---
name: "Rigid attachments of spaces without cut points are not bihomogeneous"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - ~result.bihomogeneous
status: lean
lean: TopologyByExample.RigidAttachmentOp.bihomogeneous_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal R(K)$ is not [bihomogeneous](../properties/bihomogeneous.md).

## Proof

A [bihomogeneous space is homogeneous](bihomogeneous-implies-homogeneous.md), and
$\mathcal R(K)$ is
[not homogeneous](rigid-attachment-homogeneous.md). $\blacksquare$
