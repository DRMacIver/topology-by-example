---
name: Excluding $\beta\mathbb N$ in $R_1$ spaces with finitely many orbits
kind: implication
hypotheses: [r1, finitely-many-orbits, countable-pi-character, density-at-most-c]
conclusion: ~contains-beta-nat
status: lean
lean: TopologyByExample.QuotientOrbitBounds.r1_finite_no_beta
---
## Statement

Let $X$ be an [$R_1$](../properties/r1.md) space with
[finitely many homeomorphism orbits](../properties/finitely-many-orbits.md),
[countable $\pi$-character](../properties/countable-pi-character.md) and
[density at most $\mathfrak c$](../properties/density-at-most-c.md).
Then $X$ cannot [contain a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md).

## Proof

The [orbit bound for the Kolmogorov quotient](kolmogorov-quotient-orbit-bound.md)
gives at most $\mathfrak c$ indistinguishability classes.
A Hausdorff subspace meets each indistinguishability class in
at most one point. A copy of $\beta\mathbb N$ would therefore inject
into this quotient, although it has $2^{\mathfrak c}$ points. $\blacksquare$
