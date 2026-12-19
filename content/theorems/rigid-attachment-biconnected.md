---
name: "Rigid attachments are not biconnected"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.biconnected
status: lean
lean: TopologyByExample.RigidAttachmentOp.biconnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [biconnected](../properties/biconnected.md).

## Proof

A biconnected Hausdorff space is punctiform, and $\mathcal R(K)$ contains the nondegenerate continuum $\{d_0\} \times T_0$. $\blacksquare$
