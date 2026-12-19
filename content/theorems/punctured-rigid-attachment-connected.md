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

Each point of $\mathcal N(K)$ is joined to $K \times \{0\}$ by the arc of its
branch leading to the attachment point, and this arc
[contains no tip](../operators/punctured-rigid-attachment.md). So
$\mathcal N(K)$ is the union of the connected set $K \times \{0\}$ and a family of
arcs, each of which meets it. $\blacksquare$
