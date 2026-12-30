---
name: 'Open fibres over a dense subset of a perfect Polish image'
kind: general
concerns:
  properties: [projectively-menger, polish, has-isolated-point]
status: lean
lean: TopologyByExample.BoundaryGerms.punctures
---
## Statement

Suppose $X$ maps continuously onto a nonempty
[Polish](../properties/polish.md) space $Y$ without isolated
points. If the points of $Y$ with open fibre are dense, then
$X$ is [not projectively Menger](../properties/projectively-menger.md).

## Proof

By second countability choose a countable dense subset $D$
of $Y$ consisting of points with open fibre. Its complement
is dense by the Baire theorem since each singleton is nowhere
dense. [Moving the values on these fibres](open-fibres-countable-deletion.md)
gives a continuous surjection onto $Y\setminus D$, a separable
metrizable space that
[fails the Menger property](menger-countable-dense-complement.md).
$\blacksquare$
