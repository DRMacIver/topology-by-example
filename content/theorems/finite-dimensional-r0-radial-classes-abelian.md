---
name: Radiality and countable π-character in finite-dimensional R₀ spaces with commuting homeomorphisms
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, radial, countable-pi-character, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.radial_abelian
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is [radial](../properties/radial.md) and of [countable π-character](../properties/countable-pi-character.md)
and has an [abelian homeomorphism group](../properties/abelian-homeomorphism-group.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ classes of indistinguishable points](finite-dimensional-r0-radial-classes.md).
Three points in one class would allow two transpositions sharing
one point. Both would preserve every open set, yet they would fail
to commute.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le \mathfrak c$. $\blacksquare$
