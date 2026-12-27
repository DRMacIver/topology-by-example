---
name: Local proper maps on a punctured neighbourhood
kind: general
concerns:
  properties: [metrizable, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_locally_proper_punctured_nhds
---
## Statement

Let $S\cup\{a\}$ be a neighbourhood of $a$ in a metric space $X$.
Suppose each point of $S$ has a neighbourhood in $S$ admitting a
continuous closed map with compact fibres to a
[weakly infinite-dimensional space](../properties/weakly-infinite-dimensional.md).
The target may vary from point to point.

Then $a$ is [homotopically unstable](unstable-point-localization.md)
if and only if a homotopy starting at the identity of $X$ misses
$a$ at every positive time.

## Proof

Each such neighbourhood is normal and paracompact, so the map
gives [compatible indices](weak-dimension-proper-indices.md) on it.
Apply the [punctured neighbourhood criterion](compatible-punctured-neighbourhood.md).
$\blacksquare$

## Consequences

If an unstable point admits no such deformation, no punctured
neighbourhood of it admits a continuous closed map with compact fibres
to any weakly infinite-dimensional space. Indeed, a single map on
all of $S$ suffices by taking $S$ itself for each local neighbourhood.
