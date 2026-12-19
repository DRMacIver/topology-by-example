---
name: "Rigid attachments are metrizable"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.metrizable
status: lean
lean: TopologyByExample.RigidAttachmentOp.metrizable_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [metrizable](../properties/metrizable.md).

## Proof

$\mathcal R(K)$ is a subspace of $K \times [0, 1]^{\mathbb N}$, a product of two
metrizable spaces. $\blacksquare$
