---
name: A closed copy of the radial interval topology
status: lean
lean: TopologyByExample.RefinedLimitLevel.closedEmbedding_plane
order: 1
---
## Statement

The map $z\mapsto(z,\infty,\infty)$ from the
[radial interval topology](../../radial-interval/index.md) into $X$
is a closed embedding.

## Proof

The map is injective and continuous by the trace condition on $P$.
For a radially closed subset of the plane, the complement of its
image has open trace on $P$, contains all of $L$ and contains $D$.
It is therefore open in $X$, so the map is closed. $\blacksquare$
