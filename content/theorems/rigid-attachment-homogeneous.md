---
name: "Rigid attachments are not homogeneous"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.homogeneous
status: lean
lean: TopologyByExample.RigidAttachmentOp.homogeneous_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [homogeneous](../properties/homogeneous.md).

## Proof

$\mathcal R(K)$ is [rigid](rigid-attachment-rigid.md) and has at least two
points, and a
[homogeneous rigid space has at most one point](homogeneous-rigid-implies-subsingleton.md).
$\blacksquare$
