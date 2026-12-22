---
name: Euler characteristic of a figure-eight plus a rationally acyclic space
kind: general
concerns:
  properties: [rationally-acyclic, euler-characteristic-zero]
status: lean
lean: TopologyByExample.PointStar.figureEight_sum
---
## Statement

The [disjoint sum](../operators/sum.md) of a
[rationally acyclic](../properties/rationally-acyclic.md) space and
the [figure-eight](../spaces/figure-eight/index.md) has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

Rational homology splits as the direct sum of the homology of the
summands. The rationally acyclic summand contributes one generator
in degree zero. The [figure-eight](../spaces/figure-eight/euler-characteristic-zero.md)
contributes one generator in degree zero and two in degree one. There
is no higher rational homology, so the Euler characteristic is $2-2=0$. $\blacksquare$
