---
name: Uncountable closed discrete subspaces obstruct countable extent
kind: general
status: lean
lean: TopologyByExample.not_countableExtent_of_uncountable_closed_discrete
concerns:
  properties: [countable-extent, discrete, countable]
---
## Statement

A space containing an uncountable closed discrete subspace does not have
countable extent.

## Proof

The closed discrete subspace has no accumulation points in the whole space,
contradicting the definition of countable extent. $\blacksquare$
