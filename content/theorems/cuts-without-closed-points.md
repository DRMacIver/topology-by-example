---
name: Every cut point is isolated in a connected space without closed points
kind: general
concerns:
  properties: [connected, has-cut-point, has-closed-point, has-isolated-point]
status: lean
lean: TopologyByExample.ChainAttachment.isolated_cuts_no_closed
---
## Statement

In a [connected](../properties/connected.md) space without
[closed points](../properties/has-closed-point.md), every point
whose deletion disconnects the space is isolated and nonclosed.

## Proof

Take a separation of the punctured space and let $F,G$ be the
closures of the two pieces in the original space. They can meet
only at the deleted point $p$. Since $\{p\}$ is not closed, the
intersection is empty. The disjoint nonempty closed sets $F,G$
cannot cover a connected space, so their union misses $p$.
Its complement $\{p\}$ is open. $\blacksquare$
