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

Suppose $\mathcal R(K)$ embeds in $\mathbb R$. Then so does $T_0$, which is
[rigid](../operators/rigid-attachment.md) and, being a continuum with more than
one point, not punctiform. No space that
[embeds in the real line and is not punctiform is rigid](embeddable-in-real-line-not-punctiform-implies-not-rigid.md).
$\blacksquare$
