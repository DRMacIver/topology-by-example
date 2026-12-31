---
name: '$W$-spaces of cardinality at most $\mathfrak c$ have weight at most $\mathfrak c$'
kind: implication
hypotheses: [w-space, cardinality-at-most-c]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.WSpace.weightAtMostContinuum
lean_proof: '@TopologyByExample.WSpace.weightAtMostContinuum X t h1 h2'
---
## Statement

A [$W$-space](../properties/w-space.md) of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

Let $X$ be such a space. The [weight bound for $W$-spaces](w-space-weight-bound.md)
gives a base with at most $\max\{\aleph_0,|X|\}\le\mathfrak c$ members. $\blacksquare$
