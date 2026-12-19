---
name: "Rigid attachments of finite-dimensional spaces"
kind: transfer
operator: rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.finite-dimensional
  - result.finite-dimensional
status: lean
lean: TopologyByExample.RigidAttachmentOp.finiteDimensional_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal R(K)$ be its [rigid attachment](../operators/rigid-attachment.md). If $K$ is [finite-dimensional](../properties/finite-dimensional.md), so is $\mathcal R(K)$.

## Proof

If $K$ has covering dimension at most $m$, then $\mathcal R(K)$ is the union of countably many closed subspaces of covering dimension at most $\max(m, 1)$, so by the countable sum theorem for normal spaces it has covering dimension at most $\max(m, 1)$. $\blacksquare$
