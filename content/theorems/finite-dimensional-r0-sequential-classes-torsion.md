---
name: Sequentiality in finite-dimensional R₀ spaces with a torsion homeomorphism group
kind: implication
hypotheses: [r0, finite-dimensional, density-at-most-c, sequential, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientFiniteDimension.sequential_torsion
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md)
[$R_0$](../properties/r0.md) space of
[density at most the continuum](../properties/density-at-most-c.md).
Suppose $X$ is [sequential](../properties/sequential.md)
and has a [torsion homeomorphism group](../properties/torsion-homeomorphism-group.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

There are [at most $\mathfrak c$ classes of indistinguishable points](finite-dimensional-r0-sequential-classes.md).
An infinite class would contain distinct points indexed by the integers.
The shift on these points, extended by the identity elsewhere, would
preserve every open set and have infinite order.
Thus all classes are at most countable, and the
[countable fibre bound](kolmogorov-countable-fibres-cardinality.md)
gives $|X|\le \mathfrak c$. $\blacksquare$
