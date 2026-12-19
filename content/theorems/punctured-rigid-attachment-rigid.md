---
name: Punctured rigid attachments of spaces without cut points are rigid
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - result.rigid
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.rigid_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal N(K)$ is [rigid](../properties/rigid.md).

## Proof

For an open set $Z$ of $\mathcal R(K)$ the number of pieces into which $Z$ can be split by disjoint nonempty open sets is the same for $Z$ and for its dense trace $Z \cap \mathcal N(K)$, because every free end of an edge has arbitrarily small neighbourhoods with connected traces. So a branch point of an attached branch is still distinguished in $\mathcal N(K)$ by the number of components of its complement, as in $\mathcal R(K)$, and removing a point of the copy of $K$ still splits $\mathcal N(K)$ into at most two pieces. As for the rigid attachment, a self-homeomorphism fixes every branch point of every branch; these are dense, so it is the identity. $\blacksquare$
