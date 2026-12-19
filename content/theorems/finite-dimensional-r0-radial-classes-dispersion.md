---
name: Radiality and countable π-character in finite-dimensional R₀ spaces with countable dispersion
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, radial, countable-pi-character, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.radial_dispersion
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is [radial](../properties/radial.md) and of [countable π-character](../properties/countable-pi-character.md)
and has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ classes of indistinguishable points](finite-dimensional-r0-radial-classes.md).
Two points of one class form an indiscrete and hence connected
subspace. At most one point of each class lies outside the given
countable dispersion set.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le \mathfrak c$. $\blacksquare$
