---
name: 'A σ-discrete space cannot contain $\beta\mathbb N$'
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~sigma-discrete
status: lean
lean: TopologyByExample.ContainsBetaNat.not_sigmaDiscrete
---
## Statement

No space [containing a copy of $\beta\mathbb N$](../properties/contains-beta-nat.md)
is [σ-discrete](../properties/sigma-discrete.md).

## Proof

σ-discreteness passes to subspaces by intersecting each discrete layer
with the subspace. But $\beta\mathbb N$ is
[separable](../spaces/stone-cech-naturals/separable.md) and regular,
so its [weight is at most $\mathfrak c$](separable-regular-implies-weight-at-most-c.md).
If it were σ-discrete, its
[cardinality would also be at most $\mathfrak c$](sigma-discrete-weight-at-most-c-imply-cardinality-at-most-c.md),
contrary to the [cardinality of $\beta\mathbb N$](contains-beta-nat-implies-not-cardinality-at-most-c.md).
$\blacksquare$
