---
name: 'Charts in a locally path connected space give local path connectedness'
kind: general
concerns:
  properties: [locally-path-connected, locally-half-line]
status: lean
lean: TopologyByExample.LocalModels.Charts.locally_path_connected
---
## Statement

Suppose each point of $X$ has an open neighbourhood homeomorphic to an open subset of a
locally path connected space $M$. Then $X$ is [locally path
connected](../properties/locally-path-connected.md).

## Proof

Intersect an open neighbourhood of $x$ with a chart domain at $x$. Its image is open in
$M$ and contains an open path connected neighbourhood of the image of $x$. Pull this
neighbourhood back by the chart. $\blacksquare$
