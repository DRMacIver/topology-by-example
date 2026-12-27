---
name: Compatible indices and puncturing relative homotopy classes
kind: general
concerns:
  properties: [metrizable, compact, weakly-infinite-dimensional]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.cylinder_of_compatible_indices
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$. If $Y$ [admits compatible indices](weak-dimension-compatible-indices.md),
then every continuous map $Y\times[0,1]\to X$ has a deformation
missing $a$ at every positive time.

## Proof

The projection $Y\times[0,1]\to Y$ is continuous and closed with
compact fibres. Thus its domain [admits compatible indices](proper-compatible-indices.md)
and [instantaneous avoidance](compatible-instantaneous-avoidance.md)
applies to the given map. $\blacksquare$

## Consequences

Inclusion of $X\setminus\{a\}$ induces a
[bijection of relative homotopy classes](puncturing-relative-homotopy.md)
with source $Y$, fixing prescribed values on any zero set of $Y$.
This holds in particular for [paracompact weakly infinite-dimensional sources](weak-dimension-compatible-indices.md).
