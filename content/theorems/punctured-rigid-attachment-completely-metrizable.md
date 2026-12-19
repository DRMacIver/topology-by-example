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

The rigid attachment $\mathcal R(K)$ is completely metrizable, and $\mathcal N(K)$ is the $G_\delta$ subset $\bigcap_e \{x : x_e < \ell_e\}$ of it, where $x_e$ is the coordinate of the edge $e$ and $\ell_e$ its length. A $G_\delta$ subset of a completely metrizable space is completely metrizable. $\blacksquare$
