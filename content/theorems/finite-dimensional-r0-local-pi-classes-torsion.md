---
name: Countable π-character in finite-dimensional R₀ spaces with a torsion homeomorphism group
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, countable-pi-character, torsion-homeomorphism-group]
conclusion: cardinality-at-most-2-to-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.local_pi_torsion
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is of [countable π-character](../properties/countable-pi-character.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Then $X$ has [cardinality at most $2^{\mathfrak c}$](../properties/cardinality-at-most-2-to-c.md).

## Proof

There are [at most $2^{\mathfrak c}$ classes of indistinguishable points](finite-dimensional-r0-local-pi-classes.md).
An infinite class would contain distinct points indexed by the integers.
The shift on these points, extended by the identity elsewhere, would
preserve every open set and have infinite order.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le 2^{\mathfrak c}$. $\blacksquare$
