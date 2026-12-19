---
name: "Rigid attachments have more than one point"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.subsingleton
status: lean
lean: TopologyByExample.RigidAttachmentOp.subsingleton_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not a [subsingleton](../properties/subsingleton.md).

## Proof

$\mathcal R(K)$ contains the branch $\{d_0\} \times T_0$, which has more than one point. $\blacksquare$
