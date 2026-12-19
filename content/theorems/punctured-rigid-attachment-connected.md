---
name: Punctured rigid attachments are connected
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - result.connected
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.connected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [connected](../properties/connected.md).

## Proof

Every point of an attached branch is joined to its attachment point by the arc of the branch between them. This arc contains no free end of an edge other than possibly its first point, so for a point of $\mathcal N(K)$ it lies in $\mathcal N(K)$. So every point of $\mathcal N(K)$ lies in a connected set meeting the copy $K \times \{0\}$ of $K$, which is connected. $\blacksquare$
