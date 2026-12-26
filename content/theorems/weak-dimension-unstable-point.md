---
name: Instantaneous avoidance on neighbourhoods mapping properly to weakly infinite-dimensional spaces
kind: general
concerns:
  properties: [metrizable, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.UnstablePoint.smallPushes_iff_instantPush_of_proper_weaklyInfiniteDimensional
---
## Statement

Suppose a neighbourhood $K$ of a point $a$ of a metric space $X$
admits a continuous closed map with compact fibres to a
[weakly infinite-dimensional space](../properties/weakly-infinite-dimensional.md).
Then $a$ is [homotopically unstable](unstable-point-localization.md)
if and only if there is a homotopy starting at the identity of $X$
and missing $a$ at every positive time.

## Proof

The metric space $K$ is normal and paracompact. The given proper
map therefore [supplies compatible indices](weak-dimension-proper-indices.md).
If $a$ is homotopically unstable then it is
[unstable in $K$](unstable-point-local-invariance.md). Apply
[instantaneous avoidance](compatible-instantaneous-avoidance.md) to
the identity on $K$ and [extend the conclusion](instantaneous-avoidance-local-invariance.md)
to $X$. Conversely, an instantaneous deformation can be
[localized](instantaneous-avoidance-local-invariance.md) in arbitrarily small balls.
$\blacksquare$

## Examples

The identity works if $K$ itself is weakly infinite-dimensional.
For a product of such a space with a compact space, the projection
to the first factor works.
