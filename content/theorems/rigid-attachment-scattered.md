---
name: "Rigid attachments are not scattered"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.scattered
status: lean
lean: TopologyByExample.RigidAttachmentOp.scattered_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [scattered](../properties/scattered.md).

## Proof

The set $\{d_0\} \times T_0$ is a connected $T_1$ space with more than one point,
so it is a non-empty subspace of $\mathcal R(K)$ with no isolated point.
$\blacksquare$
