---
name: "Rigid attachments do not embed in the real line"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.embeddable-in-real-line
status: lean
lean: TopologyByExample.RigidAttachmentOp.embeddableInRealLine_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is not [embeddable in the real line](../properties/embeddable-in-real-line.md).

## Proof

A compact connected subset of the real line with two points is an arc, which is not rigid, while the branch $T_0$ is a compact connected rigid space with more than one point. $\blacksquare$
