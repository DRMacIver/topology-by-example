---
name: "Rigid attachments are not countable dense homogeneous"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.RigidAttachmentOp.countableDenseHomogeneous_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

$\mathcal R(K)$ is [separable](rigid-attachment-separable.md) and
[rigid](rigid-attachment-rigid.md) and has at least two points, whereas a
[separable rigid countable dense homogeneous space has at most one point](cdh-rigid-separable-implies-subsingleton.md).
$\blacksquare$
