---
name: Punctured rigid attachments of spaces of dimension at most one
kind: transfer
operator: punctured-rigid-attachment
clauses:
- - ~arg1.connected
  - arg1.subsingleton
  - ~arg1.metrizable
  - ~arg1.separable
  - ~arg1.dim-at-most-one
  - result.dim-at-most-one
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.dimAtMostOne_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ has [dim at most one](../properties/dim-at-most-one.md), so has $\mathcal N(K)$.

## Proof

Every subspace $Y$ of an attached branch has covering dimension at most one: the points of $Y$ having, on some edge, a height that is a nonzero rational multiple of $\sqrt 2$ times the length of that edge are countable, since such a point lies on that single edge (branches are attached at dyadic heights); and the remaining points form a zero-dimensional subspace, because the sets where a coordinate is below or above such a height are open and closed in it. So $Y$ is the union of two zero-dimensional subspaces. Now $\mathcal N(K)$ is the union of the closed copy of $K$ and the countably many closed traces of the branches, and the countable closed sum theorem gives covering dimension at most one. $\blacksquare$
