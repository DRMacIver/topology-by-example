---
name: The non-endpoints form a dense path-connected set
kind: general
concerns:
  properties: [path-connected, arc-connected]
status: lean
lean: TopologyByExample.Dendroids.nonends
---
## Statement

In every [dendroid](dendroid-endpoints-exist.md) the set left after
deleting all endpoints is dense and path connected.

## Proof

At $x$ take an arc to some other point. Interior points of this
arc approach $x$ and none is an endpoint of the dendroid. This
proves density. For path connectedness, the arc joining two
non-endpoints consists entirely of non-endpoints. $\blacksquare$
