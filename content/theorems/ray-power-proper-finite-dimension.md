---
name: No proper map from the product of rays to a finite-dimensional space
kind: general
concerns:
  properties: [finite-dimensional, second-countable, metrizable]
status: lean
lean: TopologyByExample.Gate.not_proper_to_finiteDimensional
---
## Statement

The product $P=[0,\infty)^{\mathbb N}$ admits no continuous closed map
with compact fibres to a space of
[finite covering dimension](../properties/finite-dimensional.md).

## Proof

Given such a map $f:P\to Y$, the image $f(P)$ would be closed,
hence [finite-dimensional](closed-subspace-finite-dimensional.md).
As a proper image of a second countable metrizable space it would
also be [second countable](proper-image-countable-base.md) and
[metrizable](proper-image-metrization.md). It would thus be
[countable-dimensional](finite-dimensional-second-countable-regular-implies-countable-dimensional.md).
The surjection onto $f(P)$ is still closed with compact fibres, contradicting
the [obstruction for countable-dimensional targets](ray-power-proper-countable-dimension.md).
$\blacksquare$
