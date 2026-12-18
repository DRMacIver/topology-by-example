---
name: Scattered locally connected extremally disconnected spaces are locally path connected
kind: implication
hypotheses: [extremally-disconnected, scattered, locally-connected]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnected_of_extremallyDisconnected_scattered_locallyConnected
---
## Statement

Every [extremally disconnected](../properties/extremally-disconnected.md),
[scattered](../properties/scattered.md), [locally connected](../properties/locally-connected.md)
space is [locally path connected](../properties/locally-path-connected.md).

## Proof

It suffices to show that every nonempty connected open set $V$ is
path connected. By scatteredness $V$ has an isolated point $y$.
Since $V$ is open, $\{y\}$ is open in the whole space. Its closure
is clopen by extremal disconnectedness and meets $V$, so it contains
$V$ by connectedness.

Thus every neighbourhood of each $z\in V$ contains $y$. The map
on $[0,1]$ taking the value $z$ at zero and $y$ at every positive
time is therefore continuous. These paths join every point of $V$
to $y$ inside $V$. $\blacksquare$
