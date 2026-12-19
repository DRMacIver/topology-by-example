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

Let $K$ be a [connected](../properties/connected.md) [separable](../properties/separable.md) [metrizable](../properties/metrizable.md) space with at least two points, and let $\mathcal N(K)$ be its [punctured rigid attachment](../operators/punctured-rigid-attachment.md). If $K$ has [covering dimension at most one](../properties/dim-at-most-one.md), so has $\mathcal N(K)$.

## Proof

Every [subspace of a branch $T_n$](rigid-attachment-dim-at-most-one.md) has
covering dimension at most one. So $\mathcal N(K)$ is the union of the closed copy
$K \times \{0\}$ of $K$ and the sets
$\mathcal N(K) \cap (\{d_n\} \times T_n)$, countably many closed subspaces, each of
covering dimension at most one. Since $\mathcal N(K)$ is metrizable, hence
normal, the countable closed sum theorem gives covering dimension at most one.
$\blacksquare$
