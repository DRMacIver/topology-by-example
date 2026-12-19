---
name: Radiality and countable π-character in finite-dimensional R₀ spaces and the number of distinguishable points
kind: general
concerns:
  properties: [r0, finite-dimensional, density-at-most-c, radial, countable-pi-character, cardinality-at-most-c]
status: lean
lean: TopologyByExample.QuotientFiniteDimension.radial
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [radial](../properties/radial.md) and of [countable π-character](../properties/countable-pi-character.md),
its [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
has cardinality at most $\mathfrak c$.

## Proof

The quotient is [$T_1$](kolmogorov-quotient-r0.md) and has the
[same covering dimension as $X$](kolmogorov-quotient-covering-dimension.md).
The image of a dense set of size at most $\mathfrak c$ is dense
and has size at most $\mathfrak c$.
The quotient inherits both [radiality](kolmogorov-quotient-radial.md)
and [countable π-character](kolmogorov-quotient-countable-pi-character.md).
Apply the [cardinal bound for the $T_1$ case](radial-pi-character-small-density-t1-finite-dimensional.md). $\blacksquare$
