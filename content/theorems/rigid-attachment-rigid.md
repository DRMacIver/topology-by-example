---
name: "Rigid attachments of spaces without cut points are rigid"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - arg1.has-cut-point
  - result.rigid
status: lean
lean: TopologyByExample.RigidAttachmentOp.rigid_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ has no [cut point](../properties/has-cut-point.md), then $\mathcal R(K)$ is [rigid](../properties/rigid.md).

## Proof

Let $h$ be a self-homeomorphism of $\mathcal R(K)$. A branch point of the attached branch $T_n$ is characterised by the number and the shapes of the components of its complement: removing a point of the copy of $K$ leaves it connected, and the branches are pairwise non-homeomorphic. So $h$ fixes every branch point of every branch. These points are dense in the union of the branches, whose closure contains $K \times \{0\}$ because the attachment points are dense, so $h$ is the identity. $\blacksquare$
