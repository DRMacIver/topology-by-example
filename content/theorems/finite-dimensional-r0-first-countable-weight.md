---
name: Weight of first-countable finite-dimensional R₀ spaces
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, first-countable]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.weight
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
If $X$ is [first countable](../properties/first-countable.md), it has
[weight at most the continuum](../properties/weight-at-most-c.md).

## Proof

First countability gives sequentiality, so the
[Kolmogorov quotient has cardinality at most the continuum](finite-dimensional-r0-sequential-classes.md).
It is [first countable](kolmogorov-quotient-first-countable.md).
The union of countable open neighbourhood bases at its points is
a base of cardinality at most the continuum. Taking inverse images
gives a base of the same size on $X$, since every open set is the
inverse image of its open image. $\blacksquare$
