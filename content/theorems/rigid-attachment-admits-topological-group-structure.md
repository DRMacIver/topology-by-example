---
name: "Rigid attachments do not admit a topological group structure"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.admits-topological-group-structure
status: lean
lean: TopologyByExample.RigidAttachmentOp.admitsTopologicalGroupStructure_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ does not [admit a topological group structure](../properties/admits-topological-group-structure.md).

## Proof

In a topological group, translation by $y x^{-1}$ on the left is a
homeomorphism taking $x$ to $y$. So a topological group with two distinct points
is not rigid. But $\mathcal R(K)$ has at least two points and is
[rigid](rigid-attachment-rigid.md). $\blacksquare$
