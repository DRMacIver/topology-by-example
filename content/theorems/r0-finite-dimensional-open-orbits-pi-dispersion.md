---
name: A cardinal bound under countable dispersion in finite-dimensional $R_0$ spaces with open orbits
kind: implication
hypotheses: [r0, finite-dimensional, open-orbits, countable-pi-character, density-at-most-c, has-countable-dispersion-set]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.QuotientOrbitBounds.dim_open_dispersion
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md) [$R_0$](../properties/r0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Suppose $X$ has a [countable dispersion set](../properties/has-countable-dispersion-set.md).
Then $X$ has [cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
Each class contains at most one point outside the dispersion set,
since two indistinguishable points form a connected subspace. Thus
each class is countable. Their union therefore has size at most $\mathfrak c$. $\blacksquare$
