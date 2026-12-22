---
name: Countable π-character in finite-dimensional R₀ spaces with countably many homeomorphisms
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, countable-pi-character, countable-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.local_pi_countable
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is of [countable π-character](../properties/countable-pi-character.md)
and has only [countably many homeomorphisms](../properties/countable-homeomorphism-group.md).
Then $X$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

There are [at most $2^{\mathfrak c}$ classes of indistinguishable points](finite-dimensional-r0-local-pi-classes.md).
In each class, fix a point and interchange it with any member of
the class. These permutations preserve every open set, so distinct
members give distinct homeomorphisms.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
