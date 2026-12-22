---
name: "Rigid attachments are not discrete"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.discrete
status: lean
lean: TopologyByExample.RigidAttachmentOp.discrete_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [discrete](../properties/discrete.md).

## Proof

$\mathcal R(K)$ contains the connected set $\{d_0\} \times T_0$, which has more
than one point. A subspace of a discrete space is discrete, and a discrete space
with two points is not connected. $\blacksquare$
