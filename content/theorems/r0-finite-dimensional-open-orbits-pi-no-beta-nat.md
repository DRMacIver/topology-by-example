---
name: Excluding $\beta\mathbb N$ in finite-dimensional $R_0$ spaces with open orbits
kind: implication
hypotheses: [r0, finite-dimensional, open-orbits, countable-pi-character, density-at-most-c]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.QuotientOrbitBounds.dim_open_no_beta
---
## Statement

Let $X$ be a [finite-dimensional](../properties/finite-dimensional.md) [$R_0$](../properties/r0.md) space with
[open homeomorphism orbits](../properties/open-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Then $X$ cannot [contain a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
A Hausdorff subspace meets each indistinguishability class in
at most one point. A copy of $\beta\mathbb N$ would therefore inject
into this quotient, although it has $2^{\mathfrak c}$ points. $\blacksquare$
