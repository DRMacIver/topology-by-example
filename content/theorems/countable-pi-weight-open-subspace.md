---
name: 'Open subspaces inherit countable $\pi$-weight'
kind: general
concerns:
  properties: [countable-pi-weight]
status: lean
lean: TopologyByExample.CountablePiWeight.of_isOpenEmbedding
---
## Statement

Every open subspace of a space of
[countable $\pi$-weight](../properties/countable-pi-weight.md)
has countable $\pi$-weight.

## Proof

Keep just those members of a countable $\pi$-base that lie in
the open subspace. Since every relatively open set there is open
in the whole space, each nonempty relatively open set contains
one of the retained members. $\blacksquare$
