---
name: 'Regular P-spaces of Lindelöf degree at most $\aleph_1$ are ultraparacompact'
kind: general
concerns: {properties: [regular, p-space, ultraparacompact]}
status: lean
lean: TopologyByExample.RankedP.ultra_of_degree
---
## Statement

A [regular](../properties/regular.md) [P-space](../properties/p-space.md)
in which every open cover has a subcover of size at most $\aleph_1$
is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

Refine the open cover by clopen sets using
[zero-dimensionality](p-space-regular-zero-dimensional.md).
Take a subcover of size at most $\aleph_1$ and well-order it
so that each member has only countably many predecessors.

Subtract from each member the union of its predecessors.
The remainder is open, being the intersection of the member
with countably many open complements. The remainders are
pairwise disjoint and cover the space, since each point remains
in the first member containing it. $\blacksquare$
