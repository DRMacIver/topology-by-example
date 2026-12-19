---
name: "Rigid attachments are not totally path disconnected"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.totally-path-disconnected
status: lean
lean: TopologyByExample.RigidAttachmentOp.totallyPathDisconnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [totally path disconnected](../properties/totally-path-disconnected.md).

## Proof

The branch $\{d_0\} \times T_0$ is a compact connected subspace of $\mathcal R(K)$ with more than one point; an arc in it joins two distinct points. $\blacksquare$
