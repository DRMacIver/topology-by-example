---
name: Normal functionally countable spaces have countable extent
kind: implication
hypotheses: [functionally-countable, normal]
conclusion: countable-extent
status: lean
lean: TopologyByExample.FunctionallyCountable.countableExtent
---
## Statement

Every [functionally countable](../properties/functionally-countable.md) [normal](../properties/normal.md) space
has [countable extent](../properties/countable-extent.md).

## Proof

Let $D$ be a closed discrete subspace. By the
[closed subspace theorem](functionally-countable-closed-subspaces.md),
every function $D\to\mathbb R$ has countable image, since all such
functions are continuous. If $D$ injects into the line, this gives
countability of $D$. Otherwise the line injects into $D$ and an
inverse on its image extends arbitrarily to a surjection from $D$
onto the line, a contradiction. $\blacksquare$
