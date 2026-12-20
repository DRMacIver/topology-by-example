---
name: Collectionwise normality passes from a nonempty product to both factors
kind: transfer
operator: product
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
- [~result.collectionwise-normal, arg1.collectionwise-normal]
- [~result.collectionwise-normal, arg2.collectionwise-normal]
status: lean
lean: TopologyByExample.DiagonalRoots.collectionwise_left
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.DiagonalRoots.collectionwise_left (Y := Y),
  fun _ ↦ TopologyByExample.DiagonalRoots.collectionwise_right (X := X)⟩
---
## Statement

If the [product](../operators/product.md) $X\times Y$ is nonempty and
[collectionwise normal](../properties/collectionwise-normal.md), then
both factors are collectionwise normal.

## Proof

For either projection, pull back a discrete family of closed sets in
the factor. The inverse images are closed and remain discrete, since the
open neighbourhoods witnessing discreteness also pull back. Expand the
family in the product to pairwise disjoint open sets. Their preimages
under a section obtained by fixing a point in the other factor give the
required expansion. $\blacksquare$
