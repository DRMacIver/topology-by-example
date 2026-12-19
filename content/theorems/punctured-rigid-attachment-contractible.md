---
name: Punctured rigid attachments and contractibility
kind: transfer
operator: punctured-rigid-attachment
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
lean: TopologyByExample.PuncturedRigidAttachmentOp.contractible_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). $\mathcal N(K)$ is [contractible](../properties/contractible.md) if and only if $K$ is.

## Proof

$\mathcal N(K)$ admits a
[deformation retraction](../operators/punctured-rigid-attachment.md) onto
$K \times \{0\}$, which slides each point along the arc of its branch to the
attachment point. So $\mathcal N(K)$ is homotopy equivalent to $K$, and one is
contractible exactly when the other is. $\blacksquare$
