---
name: Closed subspaces preserve countable extent
kind: general
status: lean
lean: TopologyByExample.countableExtent_of_isClosedEmbedding
concerns:
  properties: [countable-extent]
---
## Statement

Every closed subspace of a space with countable extent has countable extent.

## Proof

A closed discrete subset of a closed subspace is closed and discrete in the
whole space, and therefore countable. $\blacksquare$
