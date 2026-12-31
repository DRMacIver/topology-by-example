---
name: A closed level mapping onto the complement of a countable dense set
kind: general
concerns: {properties: [normal, projectively-menger, completely-metrizable, separable]}
status: lean
lean: TopologyByExample.CountablePunctures.not_projective
---
## Statement

Let $X$ be [normal](../properties/normal.md). Suppose a closed
$G_\delta$ in $X$ maps continuously onto $Y\setminus D$, where $Y$
is a nonempty separable completely metrizable space with no
isolated points and $D$ is countable and dense in $Y$.
Then $X$ is [not projectively Menger](../properties/projectively-menger.md).

## Proof

Otherwise the [closed $G_\delta$ inherits the property](projective-closed-gdelta-normal.md).
Its image is separable and metrizable, so it would be Menger.
This contradicts the [countable deletion result](menger-countable-dense-complement.md). $\blacksquare$
