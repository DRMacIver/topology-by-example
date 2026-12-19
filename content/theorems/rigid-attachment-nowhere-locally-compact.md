---
name: "Rigid attachments are not nowhere locally compact"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.nowhere-locally-compact
status: lean
lean: TopologyByExample.RigidAttachmentOp.nowhereLocallyCompact_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

The points of $\{d_0\} \times T_0$ with positive first stem coordinate form a nonempty open subset of $\mathcal R(K)$ contained in the compact set $\{d_0\} \times T_0$. $\blacksquare$
