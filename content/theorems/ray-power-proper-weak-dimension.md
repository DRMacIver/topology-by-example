---
name: No proper map from the product of rays to a weakly infinite-dimensional space
kind: general
concerns:
  properties: [weakly-infinite-dimensional, metrizable, paracompact]
status: lean
lean: TopologyByExample.Gate.not_proper_to_weaklyInfiniteDimensional
---
## Statement

There is no continuous closed map with compact fibres from
$P=[0,\infty)^{\mathbb N}$ to a
[weakly infinite-dimensional space](../properties/weakly-infinite-dimensional.md).

## Proof

The product $P$ is metrizable, hence normal and paracompact.
Such a map would imply that $P$
[admits compatible indices](weak-dimension-proper-indices.md).
But the increasing open covers $E_{ij}=\{x:x_i<j\}$ admit
[no compatible indices](haver-coordinate-obstruction.md).
$\blacksquare$

## Consequences

Every proper image of $P$ is strongly infinite-dimensional, since
the induced map onto the image is again proper. Every neighbourhood
of every point of $\mathbb R^{\mathbb N}$ has the same obstruction.
Indeed, it [receives a proper map from $P$](real-power-neighbourhood-proper-maps.md),
and composites of proper maps are proper.
