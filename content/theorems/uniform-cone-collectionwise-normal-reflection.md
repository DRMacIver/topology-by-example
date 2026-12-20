---
name: A collectionwise normal uniform-height cone has collectionwise normal base
kind: transfer
operator: uniform-cone
clauses:
- [~result.collectionwise-normal, arg1.collectionwise-normal]
status: lean
lean: TopologyByExample.DiagonalRoots.collectionwise_cone
lean_proof: "fun _ ↦ TopologyByExample.DiagonalRoots.collectionwise_cone"
---
## Statement

If the [uniform-height cone](../operators/uniform-cone.md) over $X$ is
[collectionwise normal](../properties/collectionwise-normal.md), so is $X$.

## Proof

The copy of $X$ at height one is closed. Thus any discrete family of
closed sets in this copy consists of closed sets in the cone and remains
discrete there. Indeed, lift the witnessing open neighbourhoods to the
cone and use the open complement of the copy at every other point.
Intersect a pairwise disjoint open expansion in the cone with the copy.
$\blacksquare$
