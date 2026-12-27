---
property: locally-connected
value: false
status: lean
lean: TopologyByExample.LeftDeletion.Line.not_locally_connected
lean_proof: 'TopologyByExample.LeftDeletion.Line.not_locally_connected I'
---
Take an [open neighbourhood $W$](../results/barriers.md) of $x$
missing points arbitrarily close to $x$ on the left. Every smaller
neighbourhood contains some $y<x$ by the
[left-hand neighbourhood condition](../results/neighbourhoods.md).
It misses a point between $y$ and $x$, so cannot be connected.
Indeed its continuous image in the ordinary line would have to be
an interval. $\blacksquare$
