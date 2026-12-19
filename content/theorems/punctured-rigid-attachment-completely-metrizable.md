---
name: Punctured rigid attachments of completely metrizable spaces
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.completely-metrizable
  - result.completely-metrizable
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.completelyMetrizable_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ is [completely metrizable](../properties/completely-metrizable.md), so is $\mathcal N(K)$.

## Proof

The rigid attachment $\mathcal R(K)$ is
[completely metrizable](rigid-attachment-completely-metrizable.md). Writing $x_e$
for the coordinate of $x$ on the edge $e$,

$$\mathcal N(K) = \bigcap_e \{x \in \mathcal R(K) : x_e < 2^{-e}\}$$

is a $G_\delta$ subset of it, and a $G_\delta$ subset of a completely metrizable
space is completely metrizable. $\blacksquare$
