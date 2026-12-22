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

The points of $T_0$ whose only non-zero coordinate is the one on the edge $s_0$
form that edge, a segment of length $2^{-s_0}$. So
$t \mapsto (d_0, z^t)$, where $z^t$ has $s_0$-th coordinate $t \, 2^{-s_0}$ and all
others $0$, is a non-constant path in $\mathcal R(K)$. $\blacksquare$
