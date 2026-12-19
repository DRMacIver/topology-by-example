---
name: Countable π-character in finite-dimensional R₀ spaces with local countability
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, countable-pi-character, locally-countable]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.local_pi_local
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is of [countable π-character](../properties/countable-pi-character.md)
and has a [countable neighbourhood at each point](../properties/locally-countable.md).
Then $X$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

There are [at most $2^{\mathfrak c}$ classes of indistinguishable points](finite-dimensional-r0-local-pi-classes.md).
Every neighbourhood of a point contains its entire class. In
particular a countable neighbourhood bounds the size of the class.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
