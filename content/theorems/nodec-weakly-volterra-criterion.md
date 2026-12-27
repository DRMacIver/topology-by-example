---
name: 'Weak Volterra in nodec spaces'
kind: general
concerns:
  properties: [nodec, second-category, weakly-volterra, resolvable]
status: lean
lean: TopologyByExample.NodecSpace.weaklyVolterra_iff
---
## Statement

A [nodec](../properties/nodec.md) space is
[weakly Volterra](../properties/weakly-volterra.md) if and only if
it is of [second category](../properties/second-category.md) or is
[irresolvable](../properties/resolvable.md).

## Proof

Spaces of [second category](second-category-implies-weakly-volterra.md)
and [irresolvable spaces](not-weakly-volterra-implies-resolvable.md)
are weakly Volterra. Conversely, if the space is meagre and resolvable,
the two disjoint dense sets are
[$G_\delta$ sets](meagre-nodec-subsets-gdelta.md). Hence the weak
Volterra property fails. $\blacksquare$
