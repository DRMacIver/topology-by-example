---
name: No proper map from the product of rays to a countable-dimensional space
kind: general
concerns:
  properties: [second-countable, metrizable, countable-dimensional]
status: lean
lean: TopologyByExample.Gate.not_proper_to_countableDimensional
---
## Statement

The product $P=[0,\infty)^{\mathbb N}$ admits no continuous closed map
with compact fibres to a
[countable-dimensional](../properties/countable-dimensional.md) space.

## Proof

Given such a map $f:P\to Y$, the image $f(P)$ would be
[countable-dimensional](subspace-countable-dimensional.md).
As a proper image of a second countable metrizable space it would
itself be [second countable](proper-image-countable-base.md) and
[metrizable](proper-image-metrization.md). It would therefore
[have Haver's property $C$](haver-countable-dimensional.md),
contradicting the
[proper image obstruction](ray-power-proper-image.md).
$\blacksquare$
