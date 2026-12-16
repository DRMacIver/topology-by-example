---
name: Points inseparable from an origin
order: 2
status: lean
lean: TopologyByExample.ManyLines.contacts_origin
---
## Statement

For an origin $x$ in the [sum](../index.md), the points that cannot be
separated from $x$ by disjoint open sets are exactly the origins of its
summand, including $x$ itself.

## Proof

Different summands are disjoint and open. Within a summand, projecting
onto the real line separates each nonorigin from $x$. Two origins have
[intersecting neighbourhoods](../../../families/lines-with-origins/results/neighbourhoods-of-origins-meet.md)
since every neighbourhood of either contains a punctured interval
about zero in the shared part of the line. $\blacksquare$
