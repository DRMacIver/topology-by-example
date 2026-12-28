---
name: Countable extent for strongly star-compact spaces with a small diagonal of size ℵ₁
kind: implication
hypotheses: [strongly-star-compact, small-diagonal, cardinality-aleph-one]
conclusion: countable-extent
status: lean
lean: TopologyByExample.StarCover.StronglyStarCompact.countableExtent
lean_proof: TopologyByExample.StarCover.StronglyStarCompact.countableExtent h1 (.inr h2) h3
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
space with a
[small diagonal](../properties/small-diagonal.md) of [size $\aleph_1$](../properties/cardinality-aleph-one.md)
has [countable extent](../properties/countable-extent.md).

## Proof

An uncountable closed discrete subset would have size at least
$\aleph_1$, but [its size must be strictly smaller](strongly-star-compact-small-diagonal-closed-discrete-bound.md)
than that of the space. $\blacksquare$
