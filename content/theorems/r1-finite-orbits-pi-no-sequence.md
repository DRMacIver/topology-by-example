---
name: A cardinal bound without injective convergent sequences in $R_1$ spaces with finitely many orbits
kind: implication
hypotheses: [r1, finitely-many-orbits, countable-pi-character, density-at-most-c, ~has-nontrivial-convergent-sequence]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientOrbitBounds.r1_finite_sequence
---
## Statement

Let $X$ be an [$R_1$](../properties/r1.md) space with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Suppose $X$ has [no nontrivial convergent sequence](../properties/has-nontrivial-convergent-sequence.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
An infinite class contains an injective sequence converging
to every point of that class, since every open set meeting the class
contains it. Thus each class is finite. Their union therefore has size at most $\mathfrak c$. $\blacksquare$
