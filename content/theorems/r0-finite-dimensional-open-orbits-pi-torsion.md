---
name: A cardinal bound under torsion in finite-dimensional $R_0$ spaces with open orbits
kind: implication
hypotheses: [r0, finite-dimensional, open-orbits, countable-pi-character, density-at-most-c, torsion-homeomorphism-group]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientOrbitBounds.dim_open_torsion
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md) [$R_0$](../properties/r0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Suppose [every homeomorphism has finite order](../properties/torsion-homeomorphism-group.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
Every permutation within a class extends by the identity to a
homeomorphism, since open sets are unions of classes. An infinite class
would allow a shift of a copy of $\mathbb Z$, of infinite order.
Thus all classes are finite. Their union therefore has size at most $\mathfrak c$. $\blacksquare$
