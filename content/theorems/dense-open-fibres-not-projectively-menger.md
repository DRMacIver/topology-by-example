---
name: 'A space with a continuous surjection onto a nonempty perfect Polish space and open fibres over a dense set is not projectively Menger'
kind: general
concerns:
  properties: [projectively-menger, polish, has-isolated-point]
status: lean
lean: TopologyByExample.BoundaryGerms.punctures
---
## Statement

Let $f:X\to Y$ be a continuous surjection onto a nonempty
[Polish](../properties/polish.md) space without
[isolated points](../properties/has-isolated-point.md). If the points
$y\in Y$ with $f^{-1}(y)$ open in $X$ form a dense subset of $Y$, then
$X$ is not [projectively Menger](../properties/projectively-menger.md).

## Proof

By second countability choose a countable dense subset $D$
of $Y$ consisting of points with open fibre. Its complement
is dense by the Baire theorem since each singleton is nowhere
dense. [Moving the values on these fibres](open-fibres-countable-deletion.md)
gives a continuous surjection onto $Y\setminus D$, a separable
metrizable space that
[fails the Menger property](menger-countable-dense-complement.md).
$\blacksquare$
