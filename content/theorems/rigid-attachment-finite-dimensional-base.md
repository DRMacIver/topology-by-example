---
name: "Rigid attachments and dimension: finite-dimensional"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~result.finite-dimensional
  - arg1.finite-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.finiteDimensional_transfer_base
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $\mathcal R(K)$ is [finite-dimensional](../properties/finite-dimensional.md), so is $K$.

## Proof

If $\dim \mathcal R(K) \le m$, then $\dim K \le m$, because $K \times \{0\}$ is a
closed copy of $K$ in $\mathcal R(K)$ and covering dimension does not increase on
closed subspaces. $\blacksquare$
