---
name: 'Diagonal criterion for submetrizability when the square has countable extent'
kind: general
concerns:
  properties: [t1, countable-extent, submetrizable]
status: lean
lean: TopologyByExample.SquareExtent.zero_iff_submetrizable
---
## Statement

Let $X$ be a $T_1$ space whose square has countable extent.
Then $X$ is [submetrizable](../properties/submetrizable.md) if
and only if its diagonal is a zero set in $X^2$.

## Proof

*Sufficiency.* A [separable metrizable compression](square-extent-zero-diagonal.md)
gives a coarser metrizable topology.

*Necessity.* Any metric inducing a coarser topology is continuous
on the given product and has the diagonal as its zero set. $\blacksquare$
