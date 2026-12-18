---
name: A Noetherian T₀ space of weight at most continuum has cardinality at most continuum
kind: implication
hypotheses: [noetherian, t0, weight-at-most-c]
conclusion: cardinality-at-most-c
status: lean
lean: TopologyByExample.cardinalityAtMostContinuum_of_noetherian_weight
---
## Statement

A [Noetherian](../properties/noetherian.md) [T₀](../properties/t0.md) space
of [weight at most continuum](../properties/weight-at-most-c.md)
has [cardinality at most continuum](../properties/cardinality-at-most-c.md).

## Proof

Take a basis of size at most continuum. Each open set is compact, so
it is a union of finitely many members of the basis. There are at most
continuum many such finite families. Distinct points in a T₀ space
have distinct closures, so mapping each point to the complement of its
closure injects the space into its family of open sets. $\blacksquare$
