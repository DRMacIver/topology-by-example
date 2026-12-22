---
name: Countable dimension of the base of a punctured rigid attachment
kind: transfer
operator: punctured-rigid-attachment
clauses:
  - [~arg1.connected, arg1.subsingleton, ~arg1.metrizable, ~arg1.separable, ~result.countable-dimensional, arg1.countable-dimensional]
status: lean
lean: TopologyByExample.PuncturedRigidAttachmentOp.countableDimensional_transfer_base
---
## Statement

Let $K$ be a [connected](../properties/connected.md)
[separable](../properties/separable.md) [metrizable](../properties/metrizable.md)
space with at least two points. If its
[punctured rigid attachment](../operators/punctured-rigid-attachment.md)
is [countable-dimensional](../properties/countable-dimensional.md), so is $K$.

## Proof

Deleting the tips leaves the embedded copy of $K$ intact.
Intersect a countable cover by zero-dimensional subspaces with this
copy. The intersections are still zero-dimensional. $\blacksquare$
