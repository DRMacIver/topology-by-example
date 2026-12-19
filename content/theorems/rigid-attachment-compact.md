---
name: "Rigid attachments and compactness"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.compact
  - result.compact
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.compact
  - arg1.compact
status: lean
lean: TopologyByExample.RigidAttachmentOp.compact_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [compact](../properties/compact.md) if and only if $K$ is.

## Proof

$K \times \{0\}$ is a retract of $\mathcal R(K)$, hence a closed subset of this
metrizable space. So if $\mathcal R(K)$ is compact, so is $K$.

Conversely, if $K$ is compact then so is $K \times [0, 1]^{\mathbb N}$, and
$\mathcal R(K)$ is [closed in it](../operators/rigid-attachment.md).
$\blacksquare$
