---
name: 'Fixing a horizontal section'
order: 16
status: lean
lean: TopologyByExample.JonesGraph.Example.pins
---
## Statement

Any self-homeomorphism fixing all graph points at one height $y$
is the identity.

## Proof

The [first coordinates](levels.md) of the fixed points meet every
open interval, since each such interval contains an uncountable
closed set. An [order-reversing map](order.md) cannot fix two distinct
points. An increasing map moving a point would also move any point
strictly between that point and its image, contrary to this density. $\blacksquare$
