---
name: Closed discrete sets in strongly star-compact T₁ spaces of size at most continuum
kind: implication
hypotheses: [strongly-star-compact, t1, cardinality-at-most-c]
conclusion: ~closed-discrete-continuum
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.no_closedDiscreteContinuum
lean_proof: TopologyByExample.StarCover.StronglyStarCompact.no_closedDiscreteContinuum h1 (.inl h2) h3
---
## Statement

A [strongly star-compact](../properties/strongly-star-compact.md) [$T_1$](../properties/t1.md)
space of
[size at most $\mathfrak c$](../properties/cardinality-at-most-c.md)
has no [closed discrete subset of size $\mathfrak c$](../properties/closed-discrete-continuum.md).

## Proof

Every uncountable closed discrete subset has
[strictly fewer points](strongly-star-compact-closed-discrete-bound.md)
than the space itself. $\blacksquare$
