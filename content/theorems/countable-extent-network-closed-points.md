---
name: A countable network from countable extent and closed points
kind: general
concerns:
  properties: [countable-extent, sigma-locally-finite-network, has-closed-point, countable-network]
status: lean
lean: TopologyByExample.SigmaLocallyFiniteNetwork.countable_of_closedPoints
---
## Statement

Let $X$ have [countable extent](../properties/countable-extent.md) and a
[σ-locally finite network](../properties/sigma-locally-finite-network.md).
If the closure of every singleton contains a
[closed point](../properties/has-closed-point.md) or meets a fixed
countable set $D$, then $X$ has a
[countable network](../properties/countable-network.md).

## Proof

Write the network as a countable union of locally finite families.
After discarding the empty set, each family is
[countable by the closed point criterion](countable-extent-locally-finite-closed-points.md).
Their union is a countable network. $\blacksquare$
