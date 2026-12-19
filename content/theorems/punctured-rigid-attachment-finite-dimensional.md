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

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ is [finite dimensional](../properties/finite-dimensional.md), so is $\mathcal N(K)$.

## Proof

Every subspace of an attached branch has covering dimension at most one, as in the case of dimension at most one. If $K$ has covering dimension at most $n$, then $\mathcal N(K)$, the union of the closed copy of $K$ and the countably many closed traces of the branches, has covering dimension at most $\max(n, 1)$ by the countable closed sum theorem. $\blacksquare$
