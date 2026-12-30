---
name: 'A continuum bound on the weight of a $W$-space'
kind: implication
hypotheses: [cardinality-at-most-c, w-space]
conclusion: weight-at-most-c
status: lean
lean: TopologyByExample.WSpace.weightAtMostContinuum
lean_proof: '@TopologyByExample.WSpace.weightAtMostContinuum X t h2 h1'
---
## Statement

A [$W$-space](../properties/w-space.md) of
[cardinality at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md).

## Proof

The [weight bound for $W$-spaces](w-space-weight-bound.md) gives
$w(X)\le\max\{\aleph_0,|X|\}\le\mathfrak c$. $\blacksquare$
