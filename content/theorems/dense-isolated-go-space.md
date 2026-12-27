---
name: 'Generalized ordered spaces with dense isolated points'
kind: general
concerns:
  properties: [go-space, totally-disconnected]
status: lean
lean: TopologyByExample.IsolatedSequences.ordered_disconnected
---
## Statement

A [generalized ordered space](../properties/go-space.md) with dense
isolated points is totally disconnected.

## Proof

The two open rays at each point are open in the space. Indeed a
convex neighbourhood of a point on either side can be chosen to
avoid the endpoint, by $T_1$, and hence lies entirely on that side.

Suppose a connected set contains $a<b$. It contains the whole
interval $(a,b)$ since a missing point there would separate the
set by open rays. The interval is nonempty since otherwise the
rays $(-\infty,b)$ and $(a,\infty)$ would separate the set.
Consequently there is an isolated point between $a$ and $b$.
Its clopen singleton gives a separation after all. $\blacksquare$
