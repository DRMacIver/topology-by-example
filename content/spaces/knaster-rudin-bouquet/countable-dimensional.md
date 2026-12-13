---
value: true
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.dim_zero
---
## Proof

The basic boxes of [Rudin’s space](../rudin-dowker-space/index.md) are clopen.
At a point outside a given box, choose a coordinate violating the defining bounds.
A smaller basic box around that point can be kept on the same side of the
violated bound in this coordinate. Thus the index space is zero-dimensional.
This covers the feet by countably many zero-dimensional subspaces.

Restrict a [countable cover of the fan by zero-dimensional subspaces](../knaster-kuratowski-fan/countable-dimensional.md)
to the open petal. For each member take the union of its copies across all
petals. This is a disjoint topological sum of zero-dimensional spaces and
hence zero-dimensional. These countably many unions, the cover of the feet
and the apex singleton suffice. $\blacksquare$
