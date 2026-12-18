---
name: Extremally disconnected spaces with open components are locally connected
kind: implication
hypotheses: [extremally-disconnected, open-components]
conclusion: locally-connected
status: lean
lean: TopologyByExample.StoneComponents.locally_connected
---
## Statement

An [extremally disconnected](../properties/extremally-disconnected.md)
space with [open components](../properties/open-components.md) is
[locally connected](../properties/locally-connected.md).

## Proof

Let $C$ be a component. Every nonempty open subset of $C$ is open in
the space, because $C$ is open. Its closure is clopen and meets $C$,
so connectedness forces the closure to contain $C$. Thus any two
nonempty open subsets of $C$ intersect. In particular each nonempty
open subset of $C$ is connected, since two open pieces of a separation
would also be open in $C$.

Intersecting an open neighbourhood of a point with its component gives
a connected open neighbourhood inside the original one. $\blacksquare$
