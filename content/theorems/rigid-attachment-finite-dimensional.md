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

Let $\dim K \le m$. Each
[branch has covering dimension at most one](rigid-attachment-dim-at-most-one.md),
so $\mathcal R(K)$ is the union of countably many closed subspaces,
$K \times \{0\}$ and the sets $\{d_n\} \times T_n$, of covering dimension at most
$\max(m, 1)$. Since $\mathcal R(K)$ is normal, the countable sum theorem gives
$\dim \mathcal R(K) \le \max(m, 1)$. $\blacksquare$
