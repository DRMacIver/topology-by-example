---
name: "Rigid attachments are connected"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.connected
status: lean
lean: TopologyByExample.RigidAttachmentOp.connected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [connected](../properties/connected.md).

## Proof

Every point $(k, z)$ is joined to $(k, 0)$ by the arc of its branch from the root, so every point lies in a connected set meeting the connected set $K \times \{0\}$. $\blacksquare$
