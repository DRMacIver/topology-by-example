---
name: Countably many images of a single space with a projective covering property
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-rothberger, projectively-hurewicz, projectively-gamma]}
status: lean
lean: TopologyByExample.Projectively.Stable.of_images
---
## Statement

Let $Y$ be covered by the ranges of continuous maps $f_n:X\to Y$ for
$n\in\mathbb N$. Then each of the [five projective covering properties](projective-selection-continuous-images.md)
passes from $X$ to $Y$.

## Proof

Given a continuous map $g:Y\to Z$ onto a separable metrizable space,
form the single map
$$
   x\longmapsto (g(f_n(x)))_{n\in\mathbb N}
$$
to $Z^{\mathbb N}$. Its image $A$ is separable metrizable, so $A$
has the covering property in question. The coordinate projections
of $A$ have ranges covering $Z$.

For the γ property use the [theorem on countably many images](gamma-space-countable-images.md).
The same argument for [Menger](menger-countable-images.md),
[Rothberger](rothberger-countable-images.md) and
[Hurewicz](hurewicz-countable-images.md) selection gives those
properties respectively. For σ-compactness, project a countable
compact cover of $A$ onto each coordinate. $\blacksquare$
