---
name: "Rigid attachments and contractibility"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.contractible
  - result.contractible
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.contractible
  - arg1.contractible
status: lean
lean: TopologyByExample.RigidAttachmentOp.contractible_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). Then $\mathcal R(K)$ is [contractible](../properties/contractible.md) if and only if $K$ is.

## Proof

$\mathcal R(K)$ admits a
[deformation retraction](../operators/rigid-attachment.md) onto $K \times \{0\}$,
which slides each point of a branch along its arc to the attachment point. So
$\mathcal R(K)$ is homotopy equivalent to $K$, and one is contractible exactly
when the other is. $\blacksquare$
