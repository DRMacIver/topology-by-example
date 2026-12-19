---
name: "Rigid attachments of spaces without cut points are not countable dense homogeneous"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.RigidAttachmentOp.countableDenseHomogeneous_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal R(K)$ is not [countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

$\mathcal R(K)$ is rigid and has more than one point, so no self-homeomorphism moves one point to another; this rules out homogeneity, and with it bihomogeneity and group structures. A countable dense homogeneous separable $T_1$ space with two points is not rigid. $\blacksquare$
