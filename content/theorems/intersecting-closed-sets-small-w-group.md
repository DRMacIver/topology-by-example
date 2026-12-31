---
name: A countability test for W-group subspaces with small diagonal
kind: general
concerns: {properties: [countable, small-diagonal, embeds-in-w-group]}
status: lean
lean: TopologyByExample.ChartOrdinal.ClosedIntersection.countable
---
## Statement

A [$T_1$](../properties/t1.md) space in which any two uncountable
closed sets meet is [countable](../properties/countable.md) if it
has a [small diagonal](../properties/small-diagonal.md) and
[embeds in a $W$-group](../properties/embeds-in-w-group.md).

## Proof

Suppose the space is uncountable. By regularity, a point with
no countable neighbourhood has an uncountable closed neighbourhood
inside every open neighbourhood. Hence all its open neighbourhoods
are cocountable. The family of pairs $(x,p)$ for $x\ne p$ then
violates the small diagonal condition, since every uncountable
subfamily has $(p,p)$ in its closure.

Thus the space is locally countable. It has countable extent,
since a closed discrete set cannot split into two uncountable
pieces. Any injection from $\omega_1$ now has [stationarily
many cuts with left cluster points](ordinal-sequence-stationary-clusters.md).
On a closed unbounded set [these are left limits](intersecting-closed-sets-w-group-cuts.md).
This [contradicts smallness of the diagonal](ordinal-left-limits-no-small-diagonal.md). $\blacksquare$
