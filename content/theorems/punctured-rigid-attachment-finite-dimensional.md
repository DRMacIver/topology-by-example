---
name: Punctured rigid attachments of finite-dimensional spaces
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.finite-dimensional
  - result.finite-dimensional
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.finiteDimensional_transfer
---

## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ is [finite-dimensional](../properties/finite-dimensional.md), so is $\mathcal N(K)$.

## Proof

Let $\dim K \le m$. Every
[subspace of a branch](rigid-attachment-dim-at-most-one.md) has covering
dimension at most one. So the metrizable space $\mathcal N(K)$ is the union of
countably many closed subspaces, the copy $K \times \{0\}$ of $K$ and the sets
$\mathcal N(K) \cap (\{d_n\} \times T_n)$, of covering dimension at most
$\max(m, 1)$. By the countable closed sum theorem for normal spaces,
$\dim \mathcal N(K) \le \max(m, 1)$. $\blacksquare$
