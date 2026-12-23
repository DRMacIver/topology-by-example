---
name: A cardinal bound under commutativity in finite-dimensional $R_0$ spaces with finitely many orbits
kind: implication
hypotheses: [r0, finite-dimensional, finitely-many-orbits, countable-pi-character, density-at-most-c, abelian-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientOrbitBounds.dim_finite_abelian
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md) [$R_0$](../properties/r0.md) space with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Suppose the [homeomorphism group is abelian](../properties/abelian-homeomorphism-group.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
All permutations within a class preserve every open set when
extended by the identity. A class with three distinct points would
give two noncommuting transpositions. Thus each class contains at most
two points. Their union therefore has size at most $\mathfrak c$. $\blacksquare$
