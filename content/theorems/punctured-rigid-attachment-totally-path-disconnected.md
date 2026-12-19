---
name: Punctured rigid attachments are not totally path-disconnected
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.totally-path-disconnected
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.totallyPathDisconnected_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is not [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

$\mathcal N(K)$ contains the edge with which the branch $T_0$ begins, with its
far end removed. This half-open arc carries a non-constant path. $\blacksquare$
