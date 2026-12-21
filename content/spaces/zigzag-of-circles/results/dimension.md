---
name: Covering dimension at most three
status: lean
lean: TopologyByExample.Zigzag.circle_dim_three
order: 1
---
## Statement

The zigzag has covering dimension at most three.

## Proof

Restrict a finite open cover to each vertex circle. On that circle
choose an open shrinking of multiplicity at most two, using the
[dimension of the circle](../../circle/dim-at-most-one.md).
For each cover member take the union of the
[stars](../second-countable.md) of the corresponding shrunken sets
over all vertices. These open sets still refine the original cover
with the same indexing and cover the zigzag. Each vertex point
belongs to at most two. At an edge point only its two endpoints
contribute, giving multiplicity at most four. $\blacksquare$
