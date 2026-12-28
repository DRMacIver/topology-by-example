---
name: Countable extent for strongly star-compact T₁ spaces of size ℵ₁
kind: implication
hypotheses: [strongly-star-compact, t1, cardinality-aleph-one]
conclusion: countable-extent
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countableExtent
lean_proof: TopologyByExample.StarCover.StronglyStarCompact.countableExtent h1 (.inl h2) h3
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md) [$T_1$](../properties/t1.md)
space of [size $\aleph_1$](../properties/cardinality-aleph-one.md)
has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable closed discrete subset would have size at least
$\aleph_1$, but [its size must be strictly smaller](strongly-star-compact-closed-discrete-bound.md)
than that of the space. $\blacksquare$
