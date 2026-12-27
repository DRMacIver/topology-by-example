---
name: Compact subsets are countable
order: 3
status: lean
lean: TopologyByExample.CountableDeletion.Moore.countable_of_compact
---
## Statement

Every compact subset of Moore's $L$-space is countable.

## Proof

The image of a compact set under each coordinate is closed in the circle.
At coordinate $\alpha$ the value $-z_\alpha$ never occurs, since all
values are nonnegative multiples of $z_\alpha$ and $z_\alpha$ has
infinite order. Thus none of these images is dense. An
[uncountable set has dense images](dense-projections.md) at all but
countably many coordinates. $\blacksquare$
