---
name: Factoring squares under coherence, fan tightness and countable dispersion
kind: general
concerns:
  properties: [t1, coherent, countable-fan-tightness, has-countable-dispersion-set, pseudoradial, k2-space, t2]
status: lean
lean: TopologyByExample.DispersionFan.square
---
## Statement

Let $X$ be a [coherent](../properties/coherent.md)
[$T_1$](../properties/t1.md) space with
[countable fan tightness](../properties/countable-fan-tightness.md)
and a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Suppose $X$ is [pseudoradial](../properties/pseudoradial.md)
or [compactly generated](../properties/k2-space.md).

Every continuous $f:I^2\to X$ factors as
$$I^2\xrightarrow{g}Y\xrightarrow{q}X$$
where $g$ and $q$ are continuous, $Y$ is Hausdorff with no simple
closed curve, and each fibre of $q$ is totally disconnected.

## Proof

The image of $f$ is [Hausdorff](fan-dispersion-hausdorff-images.md).
Apply [monotone-light factorisation](monotone-light-factorisation.md)
to $f$ with this image as codomain. Composing the light map with
the inclusion into $X$ still gives a light map $q$. Thus the compact
Hausdorff intermediate space $Y$ has
[dimension at most one](light-map-countable-dispersion-dimension.md).
Every map from the square to the circle admits a continuous real
argument since the square is contractible. As $g$ is onto with
connected fibres, $Y$ contains
[no simple closed curve](monotone-image-no-circle.md). $\blacksquare$
