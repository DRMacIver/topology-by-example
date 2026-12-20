---
name: Radiality and countable π-character in finite-dimensional R₀ spaces with no nontrivial convergent sequences
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, radial, countable-pi-character, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.radial_sequence
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is [radial](../properties/radial.md) and of [countable π-character](../properties/countable-pi-character.md)
and has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ classes of indistinguishable points](finite-dimensional-r0-radial-classes.md).
An infinite class would contain an injective sequence. It would
converge to every point of that class, since every neighbourhood
of any of its points contains the whole class.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le \mathfrak c$. $\blacksquare$
