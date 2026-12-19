---
name: Punctured rigid attachments and path-connectedness
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.path-connected
  - result.path-connected
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.path-connected
  - arg1.path-connected
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.pathConnected_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [path connected](../properties/path-connected.md) if and only if $K$ is.

## Proof

If $K$ is path-connected, every point of $\mathcal N(K)$ is joined by a path inside $\mathcal N(K)$ to the copy of $K$, along the arc of its branch to the attachment point. Conversely, the projection $(k, z) \mapsto k$ maps $\mathcal N(K)$ continuously onto $K$, and continuous images of path-connected spaces are path-connected. $\blacksquare$
