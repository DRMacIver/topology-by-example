---
name: Removing an unstable point from cylinder maps using property C
kind: general
concerns:
  properties: [normal, paracompact, countable-dimensional, metrizable]
status: lean
lean: TopologyByExample.UnstablePoint.SmallPushes.cylinder_of_proper_propertyC
---
## Statement

Let $a$ be a [homotopically unstable point](unstable-point-localization.md)
of a metric space $X$. Suppose $Y$ admits a continuous closed map
$p:Y\to Z$ with compact fibres into a normal paracompact space with
[Haver's property $C$](haver-compatible-indices.md).
Every map $Y\times I\to X$ admits a homotopy missing $a$ at every
positive time.

## Proof

The composite $Y\times I\to Y\to Z$ is continuous and closed, since
$I$ is compact. Its fibre over $z$ is the compact product
$p^{-1}(z)\times I$. Apply the [deformation theorem](haver-instantaneous-deformation.md)
to the composite and the given map. $\blacksquare$
