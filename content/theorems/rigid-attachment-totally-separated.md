---
name: "Rigid attachments are not totally separated"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.totally-separated
status: lean
lean: TopologyByExample.RigidAttachmentOp.totallySeparated_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [totally separated](../properties/totally-separated.md).

## Proof

Take two distinct points of the connected set $\{d_0\} \times T_0$. A clopen
subset of $\mathcal R(K)$ containing one of them contains all of
$\{d_0\} \times T_0$, and so the other. $\blacksquare$
