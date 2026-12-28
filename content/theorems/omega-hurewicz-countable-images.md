---
name: Hurewicz finite powers for countably many images of one space
kind: general
concerns: {properties: [omega-hurewicz]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaHurewicz.of_countable_images
---
## Statement

Let $X$ have [the Hurewicz property in all finite powers](../properties/omega-hurewicz.md). If $Y$ is the union of the ranges
of a countable family of continuous maps $f_i:X\to Y$, then $Y$ has the same property.

## Proof

The space $Y^k$ is covered by the images of $X^k$ under the maps
$(x_1,\dots,x_k)\mapsto (f_{i_1}(x_1),\dots,f_{i_k}(x_k))$.
There are only countably many such maps for each finite $k$.
Apply the [countable family result for Hurewicz spaces](hurewicz-countable-images.md). $\blacksquare$
