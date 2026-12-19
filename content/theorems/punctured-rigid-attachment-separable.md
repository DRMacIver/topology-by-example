---
name: Punctured rigid attachments are separable
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.separable
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.separable_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [separable](../properties/separable.md).

## Proof

$\mathcal N(K)$ is a subspace of the separable metrizable space
$K \times [0, 1]^{\mathbb N}$, and subspaces of separable metrizable spaces are
separable. $\blacksquare$
