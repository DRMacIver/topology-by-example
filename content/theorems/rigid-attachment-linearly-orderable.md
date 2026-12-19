---
name: "Rigid attachments are not linearly orderable"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.linearly-orderable
status: lean
lean: TopologyByExample.RigidAttachmentOp.linearlyOrderable_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [linearly orderable](../properties/linearly-orderable.md).

## Proof

$\mathcal R(K)$ is second countable, and a
[second-countable linearly orderable space embeds in the real line](second-countable-linearly-orderable-implies-embeddable-in-real-line.md).
But $\mathcal R(K)$
[does not embed in the real line](rigid-attachment-embeddable-in-real-line.md).
$\blacksquare$
