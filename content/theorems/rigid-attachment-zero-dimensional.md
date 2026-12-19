---
name: "Rigid attachments are not zero-dimensional"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.zero-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.zeroDimensional_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [zero-dimensional](../properties/zero-dimensional.md).

## Proof

Zero-dimensionality passes to subspaces. The subspace $\{d_0\} \times T_0$ is
connected, $T_1$ and has more than one point, so a clopen neighbourhood in it of
one point contains every other point. Hence it is not zero-dimensional.
$\blacksquare$
