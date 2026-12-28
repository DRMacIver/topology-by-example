---
name: Weight and density bounds reflected by a two-pole extension
kind: transfer
operator: two-pole-extension
clauses:
  - [~result.weight-at-most-c, arg1.weight-at-most-c]
  - [~result.density-at-most-c, arg1.density-at-most-c]
status: lean
lean: TopologyByExample.TwoPoleExtension.weightAtMost
lean_proof: >-
  ⟨TopologyByExample.TwoPoleExtension.weightAtMost,
   TopologyByExample.TwoPoleExtension.densityAtMost⟩
---
## Statement

If the [two-pole extension](../operators/two-pole-extension.md)
of $X$ has [weight at most $\mathfrak c$](../properties/weight-at-most-c.md)
or [density at most $\mathfrak c$](../properties/density-at-most-c.md),
then $X$ satisfies the same bound.

## Proof

The original space is an open subspace. Tracing a base on it
gives a base for $X$. Intersecting a dense set with $X$ gives
a dense subset of $X$ since it is open. $\blacksquare$
