---
name: Weak infinite dimension of a punctured rigid attachment
kind: transfer
operator: punctured-rigid-attachment
clauses:
  - [~arg1.connected, arg1.subsingleton, ~arg1.metrizable, ~arg1.separable, ~arg1.weakly-infinite-dimensional, result.weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.weaklyInfiniteDimensional_transfer
---
## Statement

Let $K$ be a [connected](../properties/connected.md)
[separable](../properties/separable.md) [metrizable](../properties/metrizable.md)
space with at least two points. If $K$ is
[weakly infinite-dimensional](../properties/weakly-infinite-dimensional.md),
then so is its [punctured rigid attachment](../operators/punctured-rigid-attachment.md).

## Proof

The attachment is the union of the copy of $K$ and the
parts of the attached trees that remain after deleting the tips. Each of these countably many additional pieces
is a subspace of a countable-dimensional tree and hence
countable-dimensional. In a separable metrizable space this implies
[weak infinite dimension](countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional.md).
The attachment itself is metrizable, so the
[countable cover theorem](weakly-infinite-dimensional-countable-cover.md)
applies. $\blacksquare$
