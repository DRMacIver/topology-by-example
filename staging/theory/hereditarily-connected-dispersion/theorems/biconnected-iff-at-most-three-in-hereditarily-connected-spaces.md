---
name: Biconnectedness in hereditarily connected spaces
kind: general
concerns: {properties: [hereditarily-connected, biconnected, finite]}
status: lean
lean: TopologyByExample.biconnectedSpace_iff_finite_card_le_three
---
## Statement

A [hereditarily connected](../properties/hereditarily-connected.md) space $X$ is
[biconnected](../properties/biconnected.md) if and only if it has at most three points.

## Proof

Given four distinct points $a,b,c,d$, partition $X$ into $\{a,b\}$ and its
complement. Both sets are connected by hereditary connectedness, and the
complement contains $c$ and $d$. Hence $X$ fails to be biconnected.
Conversely, if $X$ has at most three points, no partition has two points on
each side. The whole space is connected, so it is biconnected. $\blacksquare$
